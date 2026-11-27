import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/filme.dart';

class OmdbService {

  final String apiKey = '54f9b23a';

  Future<List<Filme>> buscarFilmes(String nomeFilme) async{
    List<Filme> listaFilmes = [];

    final urlBusca = 'https://www.omdbapi.com/?s=$nomeFilme$apiKey=$apiKey';
    final responseBusca  = await http.get(Uri.parse(urlBusca));
    final dadosBusca = json.decode(responseBusca.body);
    if (dadosBusca['Search'] != null){
      for (var item in dadosBusca['Search']){
        
      }
    }
  }
}