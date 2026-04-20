import 'package:dio/dio.dart';

class ApiService {
  final Dio dio = Dio();

  // Nhớ thay thế URL dưới đây bằng URL MockAPI của cậu
  final String baseUrl = "https://69ddcc1a410caa3d47b9fdad.mockapi.io/";

  Future<void> send(String endpoint, Map<String, dynamic> data) async {
    try {
      final Response response = await dio.post("$baseUrl$endpoint", data: data);
      print(response);
    } catch (e) {
      print("Dio error: $e");
    }
  }
}
