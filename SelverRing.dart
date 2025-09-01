import 'package:flutter/material.dart';
import 'package:signinapp/DisplayItem.dart';
import 'package:signinapp/category_model.dart';
import 'package:signinapp/globalItem.dart';

// silver_detail_page.dart
class SilverDetailPage extends StatelessWidget {
  final List<CategoryItem> selverRingItems =
      allJewelryItems.where((item) => item.title.contains('خاتم فضة')).toList();
  SilverDetailPage({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "مجموعة خواتم الفضة",
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: Colors.brown[500],
      ),
      backgroundColor: const Color.fromARGB(255, 255, 255, 255),

      //
      //body began ------
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              GridView.builder(
                padding: EdgeInsets.all(10),
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),

                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2, // 2 items per row
                  crossAxisSpacing: 5,
                  mainAxisSpacing: 5,
                  childAspectRatio: 0.6, // Adjust as needed
                ),
                itemCount: selverRingItems.length,
                itemBuilder: (context, index) {
                  final item = selverRingItems[index];
                  return Container(
                    height: 300,
                    margin: const EdgeInsets.all(0),
                    width: 80,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: const [
                        BoxShadow(
                          color: Color.fromARGB(141, 190, 180, 180),
                          blurRadius: 0,
                          // offset: Offset(2, 2),
                        ),
                      ],
                    ),
                    child: Column(
                      children: [
                        SizedBox(height: 5),
                        Expanded(
                          flex: 3,
                          child: Column(
                            children: [
                              ClipRRect(
                                borderRadius: BorderRadius.circular(16),
                                child: Image.asset(item.imagePath, width: 130),
                              ),
                              Text(
                                item.title,
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              Text(
                                "${item.price.toStringAsFixed(0)} د.ع",
                                style: TextStyle(fontWeight: FontWeight.bold),
                              ),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  //shoping bottom
                                  //
                                  IconButton(
                                    icon: Icon(
                                      Icons.add_shopping_cart,
                                      color: const Color.fromARGB(
                                        255,
                                        80,
                                        121,
                                        83,
                                      ),
                                    ),
                                    onPressed: () {
                                      final index = cartItems.indexWhere(
                                        (element) =>
                                            element.title == item.title,
                                      );

                                      if (index != -1) {
                                        cartItems[index].quantity += 1;
                                      } else {
                                        final newItem = CategoryItem(
                                          title: item.title,
                                          imagePath: item.imagePath,
                                          price: item.price,
                                          quantity: 1,
                                          isFavorite: item.isFavorite,
                                          description: '',
                                        );
                                        cartItems.add(newItem);
                                      }

                                      ScaffoldMessenger.of(
                                        context,
                                      ).showSnackBar(
                                        SnackBar(
                                          content: Text(
                                            "تمت إضافة ${item.title} إلى السلة",
                                          ),
                                        ),
                                      );

                                      (context as Element).markNeedsBuild();

                                      if (!cartItems.contains(item)) {
                                        cartItems.add(item);
                                        ScaffoldMessenger.of(
                                          context,
                                        ).showSnackBar(
                                          SnackBar(
                                            content: Text(
                                              "${item.title} تمت إضافته إلى السلة",
                                            ),
                                          ),
                                        );
                                      } else {
                                        ScaffoldMessenger.of(
                                          context,
                                        ).showSnackBar(
                                          SnackBar(
                                            content: Text(
                                              "${item.title} موجود بالفعل في السلة",
                                            ),
                                          ),
                                        );
                                      }
                                    },
                                  ),
                                  //fav bottom
                                  //
                                  IconButton(
                                    onPressed: () {
                                      // Toggle favorite status
                                      item.isFavorite = !item.isFavorite;
                                      (context as Element).markNeedsBuild();
                                    },
                                    // Quick rebuild},
                                    icon: Icon(
                                      item.isFavorite
                                          ? Icons.favorite
                                          : Icons.favorite_border,
                                      color:
                                          item.isFavorite
                                              ? Colors.red
                                              : Colors.grey,
                                    ),
                                  ),
                                ],
                              ),
                              //dispaly bottom
                              //
                              TextButton(
                                onPressed: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (_) => Displayitem(item: item),
                                    ),
                                  );
                                },
                                child: Container(
                                  alignment: Alignment.center,
                                  height: 40,
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.circular(5),
                                    border: Border.all(color: Colors.black),
                                  ),
                                  child: Text(
                                    "عرض التفاصيل ",
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 13,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
