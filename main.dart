num first(num a, num b, num c) {
  num max = a;
  if (b > max) max = b;
  if (c > max) max = c;
  return max;
}

num second(List<num> numbers) {
  num sum = 0;
  numbers.forEach((num x) {
    sum += x;
  });
  return sum;
}

num third(List<num> numbers) {
  num sum = 0;
  numbers.forEach((num x) {
    sum *= x;
  });
  return sum;
}

List<E> fourth<E>(List<E> list) {
  return list.toSet().toList();
}

num fifth(num x) {
  if (x <= 1) return x;
  return x * fifth(x - 1);
}

bool sixth<E>(Iterable<E> iterable, E element) {
  return iterable.contains(element);
}

List<E> seventh<E>(List<E> list) {
  List<E> odd = [];
  for (int i = 0; i < list.length; i += 2) odd.add(list[i]);
  return odd;
}

List<E> eighth<E>(List<E> list) {
  return list.reversed.toList();
}

num ninth(List<num> list) {
  num average = 0;
  list.forEach((num x) { average += x; });
  return average / list.length;
}

int tenth<E>(List<E> list, E x) {
  return list.where((value) => value == x).length;
}

void main() {
  print(first(2, 4, 3));
  print(second([5, 2, 3, 1]));
  print(third([2, 3, 2]));
  print(fourth([3, 2, 3, 1, 2]));
  print(fifth(4));
  print(sixth([5, 2, 3, 4], 2));
  print(seventh([1, 2, 3, 4, 5, 6]));
  print(eighth([1, 2, 3, 4]));
  print(ninth([2, 3, 4]));
  print(tenth([1, 2, 3, 4, 3, 2, 6], 3));
}