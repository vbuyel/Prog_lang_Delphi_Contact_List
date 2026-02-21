unit Lab1FUsersList;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls;

type
  TForm1 = class(TForm)
    EDegree: TEdit;
    ERate: TEdit;
    LDegree: TLabel;
    LRate: TLabel;
    LAmountOfX: TLabel;
    BAddX: TButton;
    LWillBeAdded: TLabel;
    LAX: TLabel;
    LB: TLabel;
    EPolinomia: TEdit;
    BNext: TButton;
    BPrevious: TButton;
    procedure BAddXClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

Type CurrX = ^CompOfX;
  CompOfX = Record
    Degree: integer;
    Rate: double;
    NextX: CurrX;
  End;

Var
  LastX, CurrentX: CurrX;
  ErrorCode, ErrorCodeDegree, ErrorCodeRate: integer;

implementation

{$R *.dfm}



procedure TForm1.BAddXClick(Sender: TObject);
begin
  New(LastX);
  LastX^.NextX := nil;

  val(EDegree.Text, LastX^.Degree, ErrorCodeDegree);
  If length(EDegree.Text) = 0 then ErrorCodeDegree := 1;
  If ErrorCodeDegree > 0 then ShowMessage('Введите целое число в степени!');

  val(ERate.Text, LastX^.Rate, ErrorCodeRate);
  If length(EDegree.Text) = 0 then ErrorCodeRate := 1;
  If ErrorCodeRate > 0 then ShowMessage('Введите число в поле для коэффицента!');

  ErrorCode := ErrorCodeDegree + ErrorCodeRate;

  If ErrorCode = 0 then
  Begin
    If CurrentX = nil then CurrentX := LastX
    Else
    Begin
      CurrentX^.NextX := LastX;
  //    LastX := CurrentX;
    End;
  End;
end;

end.
