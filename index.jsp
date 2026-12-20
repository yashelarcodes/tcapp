<html>
    <head>
        <title>
            Temperature Converter App
        </title>
        <style>
            *{
                font-size: 40px;
                text-align: center;
            }
            body{
                background-color: beige;
            }
            input[type = radio]{
                height:20px;
                width:2%;
            }
        </style>
    </head>
    <body>
        <h1>
            Temperature Converter App
        </h1>

        <form>
            <label>Temperature</label>
            <br/>
            <input type = "number"
            step="0.01"
            name = "temp"
            placeholder="Enter Temperature"
            required
            />
            <br/>
            <br/>
            <label>Select One</label>
            <br/>
            <input type="radio"
            name = "unit"
            value="c2f"
            checked = "true"
            />
            cel to fah
            <input type="radio"
            name = "unit"
            value="f2c"
            />
            fah to cel
            <br/>
            <br/>
            <input type = "submit"
            value = "Convert"
            name = "btn"
            />
        </form>

        <%
            if(request.getParameter("btn")!=null)
            {
                try{
                    double temp = Double.parseDouble(request.getParameter("temp"));
                    String unit = request.getParameter("unit");
                    double ans = 0.0;
                    String msg = "";
                    if(unit.equals("c2f"))
                    {
                        ans = (temp * 1.9)+32;
                        msg = temp +" in cel = " + ans + " in fah";
                        out.println(msg);
                    }
                    else
                    {
                        ans = (temp - 32) / 1.9;
                        msg = temp +" in fah = " + ans + " in cel";
                        out.println(msg);
                    }
                }
                catch(NumberFormatException e)
                {
                    out.println("Temperature Should be in Numbers only");
                }
            }
            %>
    </body>
</html>