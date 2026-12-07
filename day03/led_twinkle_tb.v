`timescale 1ns/1ns

module led_twinkle_tb();

   reg Clk;
   reg Reset_n;
   wire Led;

    led_twinkle led_twinkle_a(
     .Clk(Clk),
     .Reset_n(Reset_n),
     .Led(Led)
);

    initial Clk = 1;
    always #10 Clk = !Clk;
    
    //always #10 Clk = `Clk;  
   initial begin 
    $dumpfile("led.vcd");
    $dumpvars(0, led_twinkle_tb);

   Reset_n = 0;
   #201;
   Reset_n = 1;
   #2000;
   $finish;
   end

endmodule
