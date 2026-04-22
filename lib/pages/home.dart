import 'package:flutter/material.dart';
import 'package:travelapp/services/support_widget.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  bool asia=false, europe=false, southAmerica=false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(117, 199, 248, 215),
      body: Container(
        margin: EdgeInsets.only(top: 50.0, left: 20.0, right: 20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children:[
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                children: [
                  Text("Hello , Vanessa", style: AppWidget.headlineTextStyle(22.0)),
                  Text("Welcome to TripGlide",style: TextStyle(fontFamily: 'Poppins'),)
                ],

              ),
              ClipRRect(
                borderRadius: BorderRadius.circular(60),
                child: Image.asset("images/girl.jpg", height: 70, width: 70, fit: BoxFit.cover,)),
            ],
          ),
          SizedBox(height:20.0),
          Row(
            children: [
              Expanded(
                child: Container(
                  height: 60,
                  width: MediaQuery.of(context).size.width,
                  decoration: BoxDecoration(color: Colors.white),
                  child: Center(
                    child: TextField(
                                    decoration: InputDecoration(border: InputBorder.none, hintText: "Search Location..."),
                                    
                    ),
                  ),
                ),
              ),
              SizedBox(width: 10.0),
              Container(
                padding: EdgeInsets.all(10),
                decoration: BoxDecoration(color: Colors.black, borderRadius: BorderRadius.circular(60)),
                child: Image.asset("images/filter.png",height: 80, width: 80,color: Colors.white,)
                ),
              
            ],
          ),
          SizedBox(height: 20.0,),
          Text("Select yor next trip", style:  AppWidget.headlineTextStyle(20.0),),
                SizedBox(height: 20.0,),
          Container(
            height: 50,
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: [
              asia? Container(
                 padding: EdgeInsets.only(left: 20.0, right: 20.0),
                  decoration: BoxDecoration(color: Colors.black, borderRadius: BorderRadius.circular(60)),
                  child: Text("Asia", style: TextStyle(color: Colors.white, fontSize:18.0, fontFamily: 'Poppins') , )): GestureDetector( 
                    onTap: (){
                      asia=true;
                      europe=false; 
                      southAmerica=false; 
                      setState(() {
                        
                      });
                    },
                    child: Container(
                                     padding: EdgeInsets.only(left: 20.0, right: 20.0),
                    decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(60)),
                    child: Text("Asia", style: TextStyle(color: const Color.fromARGB(196, 0, 0, 0), fontSize:18.0, fontFamily: 'Poppins') , )),
                  ),
                  SizedBox(width: 10.0),
              europe? Container(
                 padding: EdgeInsets.only(left: 20.0, right: 20.0),
                  decoration: BoxDecoration(color: Colors.black, borderRadius: BorderRadius.circular(60)),
                  child: Text("Europe", style: TextStyle(color: Colors.white, fontSize:18.0, fontFamily: 'Poppins') , )) :  GestureDetector(
                    onTap: (){
                      asia=false;
                      europe=true; 
                      southAmerica=false; 
                      setState(() {
                        
                      });
                    },
                    child: Container(
                                     padding: EdgeInsets.only(left: 20.0, right: 20.0),
                    decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(60)),
                    child: Text("Europe", style: TextStyle(color: const Color.fromARGB(196, 0, 0, 0), fontSize:18.0, fontFamily: 'Poppins') , )),
                  ),
                  SizedBox(width: 10.0),
              southAmerica? Container(
                 padding: EdgeInsets.only(left: 20.0, right: 20.0),
                  decoration: BoxDecoration(color: Colors.black, borderRadius: BorderRadius.circular(60)),
                  child: Text("South America", style: TextStyle(color: Colors.white, fontSize:18.0, fontFamily: 'Poppins') , )) : GestureDetector(
                    onTap: (){
                      asia=false;
                      europe=false; 
                      southAmerica=true; 
                      setState(() {
                        
                      });
                    },
                    child: Container(
                                     padding: EdgeInsets.only(left: 20.0, right: 20.0),
                    decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(60)),
                    child: Text("South America", style: TextStyle(color: const Color.fromARGB(196, 0, 0, 0), fontSize:18.0, fontFamily: 'Poppins') , )),
                  ),
              // Add list items here
            ],
            ),
          ),
          SizedBox(height: 20.0,),
          Center(
            child: Stack(
              children: [
                Container(
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(30.0),
                  child: Image.asset("images/france.png", height: 450, width: 380, fit: BoxFit.cover)),
                ),
                Container(
                  height: 450, width: 380,
                  decoration: BoxDecoration(gradient: LinearGradient(colors: [const Color.fromARGB(76, 0, 0, 0), Colors.black],begin: Alignment.topLeft, end: Alignment.bottomRight), borderRadius: BorderRadius.circular(30)),
                  child: Text(""),
                ),
                Container(
                  padding: EdgeInsets.only(left: 20),
                  margin: EdgeInsets.only(right: 30.0, top: 20.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                      Container(
                        padding: EdgeInsets.all(10),
                        decoration: BoxDecoration(border: Border.all(color: Colors.white)),
                        child: Icon(Icons.favorite_outline, color: Colors.white, size: 30.0,),
                      )
                      
                    ]),
                    SizedBox(height: 220.0,),
                    Text("Brazil",style: TextStyle(color: Colors.white, fontFamily: 'Poppins', fontSize: 20.0) ,),
                    Text("South America",style: TextStyle(color: Colors.white, fontFamily: 'Poppins', fontSize: 24.0) ,),
                  Container(
decoration: BoxDecoration(color: const Color.fromARGB(132, 255, 255, 255), ),
child: Row(children: [
   Text("See More",style: TextStyle(color: Colors.white, fontFamily: 'Poppins', fontSize: 20.0) ,),
   Container(
    decoration: BoxDecoration(color: Colors.white, ),
    child: Icon(Icons.arrow_forward_ios, color:  Colors.white,),
   )
],),
                  )
                  ],),
                )
              ],
            ),
          )
        ],),)
    );
  }
}

