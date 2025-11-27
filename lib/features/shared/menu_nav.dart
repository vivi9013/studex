import 'package:flutter/material.dart';

class MenuNav extends StatelessWidget {
  //1. Declaramos la variable para la tab seleccionada actual
  final int tabActual;

  //2. Declaramos la variable para la tab que se presiona
  final ValueChanged<int> onTap;
  //ALDA ESTUVO AKI

  //Inicializamos las variables
  const MenuNav({super.key, required this.tabActual, required this.onTap});

  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return BottomNavigationBar(
      currentIndex: tabActual,
      onTap: onTap, //La opcion que se toco
      type: BottomNavigationBarType.fixed,
      selectedItemColor: Colors.lightBlueAccent,
      unselectedItemColor: Colors.black,
      showSelectedLabels: true, //Mostrar texto de las opciones no seleccionadas
      items: [
        BottomNavigationBarItem(
          icon: Icon(Icons.person_outline),
          label: 'Perfil',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.school_outlined),
          label: 'Mi grupo',
        ),
      ],
    );
  }
}
