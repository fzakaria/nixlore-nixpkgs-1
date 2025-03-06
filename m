From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_firebird=5F3:_3.0.10_=E2=86=92_3.0.12?=
Date: Thu, 06 Mar 2025 17:50:10 +0000
Message-ID: <371926.c2704550616@nixpkgs.nixlore.dev>
In-Reply-To: <371926@nixpkgs.nixlore.dev>
References: <371926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371926#issuecomment-2704550616
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails to build
```
/nix/store/x4mxg72g9k7srfvp7pndgn7r92savaf6-icu4c-76.1-dev/include/unicode/uset.h:1763:5: error: 'UnicodeString' does not name a type
 1763 |     UnicodeString operator*() const {
      |     ^~~~~~~~~~~~~
/nix/store/x4mxg72g9k7srfvp7pndgn7r92savaf6-icu4c-76.1-dev/include/unicode/uset.h: In member function 'icu_76::header::USetElementIterator& icu_76::header::USetElementIterator::operator++()':
/nix/store/x4mxg72g9k7srfvp7pndgn7r92savaf6-icu4c-76.1-dev/include/unicode/uset.h:1785:66: error: 'nullptr' was not declared in this scope
 1785 |             int32_t result = uset_getItem(uset, index, &c, &end, nullptr, 0, &errorCode);
      |                                                                  ^~~~~~~
/nix/store/x4mxg72g9k7srfvp7pndgn7r92savaf6-icu4c-76.1-dev/include/unicode/ucol.h: At global scope:
/nix/store/x4mxg72g9k7srfvp7pndgn7r92savaf6-icu4c-76.1-dev/include/unicode/ucol.h:1553:25: error: 'enable_if_t' in namespace 'std' does not name a template type
 1553 |         typename = std::enable_if_t<ConvertibleToU16StringView<T> && ConvertibleToU16StringView<U>>>
      |                         ^~~~~~~~~~~
/nix/store/x4mxg72g9k7srfvp7pndgn7r92savaf6-icu4c-76.1-dev/include/unicode/ucol.h:1553:20: note: 'std::enable_if_t' is only available from C++14 onwards
 1553 |         typename = std::enable_if_t<ConvertibleToU16StringView<T> && ConvertibleToU16StringView<U>>>
      |                    ^~~
/nix/store/x4mxg72g9k7srfvp7pndgn7r92savaf6-icu4c-76.1-dev/include/unicode/ucol.h:1553:36: error: expected '>' before '<' token
 1553 |         typename = std::enable_if_t<ConvertibleToU16StringView<T> && ConvertibleToU16StringView<U>>>
      |                                    ^
/nix/store/x4mxg72g9k7srfvp7pndgn7r92savaf6-icu4c-76.1-dev/include/unicode/ucol.h:1554:55: error: expected unqualified-id before '{' token
 1554 |     bool operator()(const T& lhs, const U& rhs) const {
      |                                                       ^
/nix/store/x4mxg72g9k7srfvp7pndgn7r92savaf6-icu4c-76.1-dev/include/unicode/ucol.h:1559:26: error: 'std::string_view' has not been declared
 1559 |     bool operator()(std::string_view lhs, std::string_view rhs) const {
      |                          ^~~~~~~~~~~
/nix/store/x4mxg72g9k7srfvp7pndgn7r92savaf6-icu4c-76.1-dev/include/unicode/ucol.h:1559:48: error: 'std::string_view' has not been declared
 1559 |     bool operator()(std::string_view lhs, std::string_view rhs) const {
      |                                                ^~~~~~~~~~~
/nix/store/x4mxg72g9k7srfvp7pndgn7r92savaf6-icu4c-76.1-dev/include/unicode/ucol.h:1571:16: error: 'UnicodeString' has not been declared
 1571 |     bool match(UnicodeString lhs, UnicodeString rhs) const {
      |                ^~~~~~~~~~~~~
/nix/store/x4mxg72g9k7srfvp7pndgn7r92savaf6-icu4c-76.1-dev/include/unicode/ucol.h:1571:35: error: 'UnicodeString' has not been declared
 1571 |     bool match(UnicodeString lhs, UnicodeString rhs) const {
      |                                   ^~~~~~~~~~~~~
/nix/store/x4mxg72g9k7srfvp7pndgn7r92savaf6-icu4c-76.1-dev/include/unicode/ucol.h:1580:16: error: 'StringPiece' has not been declared
 1580 |     bool match(StringPiece lhs, StringPiece rhs) const {
      |                ^~~~~~~~~~~
/nix/store/x4mxg72g9k7srfvp7pndgn7r92savaf6-icu4c-76.1-dev/include/unicode/ucol.h:1580:33: error: 'StringPiece' has not been declared
 1580 |     bool match(StringPiece lhs, StringPiece rhs) const {
      |                                 ^~~~~~~~~~~
/nix/store/x4mxg72g9k7srfvp7pndgn7r92savaf6-icu4c-76.1-dev/include/unicode/ucol.h:1580:10: error: 'bool icu_76::header::collator::internal::Predicate<Compare, result>::match(int, int) const' cannot be overloaded with 'bool icu_76::header::collator::internal::Predicate<Compare, result>::match(int, int) const'
 1580 |     bool match(StringPiece lhs, StringPiece rhs) const {
      |          ^~~~~
/nix/store/x4mxg72g9k7srfvp7pndgn7r92savaf6-icu4c-76.1-dev/include/unicode/ucol.h:1571:10: note: previous declaration 'bool icu_76::header::collator::internal::Predicate<Compare, result>::match(int, int) const'
 1571 |     bool match(UnicodeString lhs, UnicodeString rhs) const {
      |          ^~~~~
/nix/store/x4mxg72g9k7srfvp7pndgn7r92savaf6-icu4c-76.1-dev/include/unicode/ucol.h:1592:12: error: 'constexpr' does not name a type
 1592 |     static constexpr Compare<UCollationResult> compare{};
      |            ^~~~~~~~~
/nix/store/x4mxg72g9k7srfvp7pndgn7r92savaf6-icu4c-76.1-dev/include/unicode/ucol.h:1592:12: note: C++11 'constexpr' only available with '-std=c++11' or '-std=gnu++11'
/nix/store/x4mxg72g9k7srfvp7pndgn7r92savaf6-icu4c-76.1-dev/include/unicode/ucol.h: In member function 'bool icu_76::header::collator::internal::Predicate<Compare, result>::match(int, int) const':
/nix/store/x4mxg72g9k7srfvp7pndgn7r92savaf6-icu4c-76.1-dev/include/unicode/ucol.h:1575:32: error: request for member 'getBuffer' in 'lhs', which is of non-class type 'int'
 1575 |                 toUCharPtr(lhs.getBuffer()), lhs.length(),
      |                                ^~~~~~~~~
/nix/store/x4mxg72g9k7srfvp7pndgn7r92savaf6-icu4c-76.1-dev/include/unicode/ucol.h:1575:17: error: there are no arguments to 'toUCharPtr' that depend on a template parameter, so a declaration of 'toUCharPtr' must be available [8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-fpermissive-fpermissive8;;]
 1575 |                 toUCharPtr(lhs.getBuffer()), lhs.length(),
      |                 ^~~~~~~~~~
/nix/store/x4mxg72g9k7srfvp7pndgn7r92savaf6-icu4c-76.1-dev/include/unicode/ucol.h:1575:17: note: (if you use '8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-fpermissive-fpermissive8;;', G++ will accept your code, but allowing the use of an undeclared name is deprecated)
/nix/store/x4mxg72g9k7srfvp7pndgn7r92savaf6-icu4c-76.1-dev/include/unicode/ucol.h:1575:50: error: request for member 'length' in 'lhs', which is of non-class type 'int'
 1575 |                 toUCharPtr(lhs.getBuffer()), lhs.length(),
      |                                                  ^~~~~~
/nix/store/x4mxg72g9k7srfvp7pndgn7r92savaf6-icu4c-76.1-dev/include/unicode/ucol.h:1576:32: error: request for member 'getBuffer' in 'rhs', which is of non-class type 'int'
 1576 |                 toUCharPtr(rhs.getBuffer()), rhs.length()),
      |                                ^~~~~~~~~
/nix/store/x4mxg72g9k7srfvp7pndgn7r92savaf6-icu4c-76.1-dev/include/unicode/ucol.h:1576:17: error: there are no arguments to 'toUCharPtr' that depend on a template parameter, so a declaration of 'toUCharPtr' must be available [8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-fpermissive-fpermissive8;;]
 1576 |                 toUCharPtr(rhs.getBuffer()), rhs.length()),
      |                 ^~~~~~~~~~
/nix/store/x4mxg72g9k7srfvp7pndgn7r92savaf6-icu4c-76.1-dev/include/unicode/ucol.h:1576:50: error: request for member 'length' in 'rhs', which is of non-class type 'int'
 1576 |                 toUCharPtr(rhs.getBuffer()), rhs.length()),
      |                                                  ^~~~~~
/nix/store/x4mxg72g9k7srfvp7pndgn7r92savaf6-icu4c-76.1-dev/include/unicode/ucol.h: In member function 'bool icu_76::header::collator::internal::Predicate<Compare, result>::match(int, int) const':
/nix/store/x4mxg72g9k7srfvp7pndgn7r92savaf6-icu4c-76.1-dev/include/unicode/ucol.h:1585:21: error: request for member 'data' in 'lhs', which is of non-class type 'int'
 1585 |                 lhs.data(), lhs.length(),
      |                     ^~~~
/nix/store/x4mxg72g9k7srfvp7pndgn7r92savaf6-icu4c-76.1-dev/include/unicode/ucol.h:1585:33: error: request for member 'length' in 'lhs', which is of non-class type 'int'
 1585 |                 lhs.data(), lhs.length(),
      |                                 ^~~~~~
/nix/store/x4mxg72g9k7srfvp7pndgn7r92savaf6-icu4c-76.1-dev/include/unicode/ucol.h:1586:21: error: request for member 'data' in 'rhs', which is of non-class type 'int'
 1586 |                 rhs.data(), rhs.length(),
      |                     ^~~~
/nix/store/x4mxg72g9k7srfvp7pndgn7r92savaf6-icu4c-76.1-dev/include/unicode/ucol.h:1586:33: error: request for member 'length' in 'rhs', which is of non-class type 'int'
 1586 |                 rhs.data(), rhs.length(),
      |                                 ^~~~~~
/nix/store/x4mxg72g9k7srfvp7pndgn7r92savaf6-icu4c-76.1-dev/include/unicode/ucol.h:1582:16: error: there are no arguments to 'compare' that depend on a template parameter, so a declaration of 'compare' must be available [8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-fpermissive-fpermissive8;;]
 1582 |         return compare(
      |                ^~~~~~~
/nix/store/x4mxg72g9k7srfvp7pndgn7r92savaf6-icu4c-76.1-dev/include/unicode/ucol.h: At global scope:
/nix/store/x4mxg72g9k7srfvp7pndgn7r92savaf6-icu4c-76.1-dev/include/unicode/ucol.h:1602:7: error: expected nested-name-specifier before 'equal_to'
 1602 | using equal_to = internal::Predicate<std::equal_to, UCOL_EQUAL>;
      |       ^~~~~~~~
/nix/store/x4mxg72g9k7srfvp7pndgn7r92savaf6-icu4c-76.1-dev/include/unicode/ucol.h:1609:7: error: expected nested-name-specifier before 'greater'
 1609 | using greater = internal::Predicate<std::equal_to, UCOL_GREATER>;
      |       ^~~~~~~
/nix/store/x4mxg72g9k7srfvp7pndgn7r92savaf6-icu4c-76.1-dev/include/unicode/ucol.h:1616:7: error: expected nested-name-specifier before 'less'
 1616 | using less = internal::Predicate<std::equal_to, UCOL_LESS>;
      |       ^~~~
/nix/store/x4mxg72g9k7srfvp7pndgn7r92savaf6-icu4c-76.1-dev/include/unicode/ucol.h:1623:7: error: expected nested-name-specifier before 'not_equal_to'
 1623 | using not_equal_to = internal::Predicate<std::not_equal_to, UCOL_EQUAL>;
      |       ^~~~~~~~~~~~
/nix/store/x4mxg72g9k7srfvp7pndgn7r92savaf6-icu4c-76.1-dev/include/unicode/ucol.h:1630:7: error: expected nested-name-specifier before 'greater_equal'
 1630 | using greater_equal = internal::Predicate<std::not_equal_to, UCOL_LESS>;
      |       ^~~~~~~~~~~~~
/nix/store/x4mxg72g9k7srfvp7pndgn7r92savaf6-icu4c-76.1-dev/include/unicode/ucol.h:1637:7: error: expected nested-name-specifier before 'less_equal'
 1637 | using less_equal = internal::Predicate<std::not_equal_to, UCOL_GREATER>;
      |       ^~~~~~~~~~
make[3]: *** [make.rules:106: /build/source/temp/Release/common/unicode_util.o] Error 1
make[3]: Leaving directory '/build/source/gen'
make[2]: *** [Makefile:192: master_process] Error 2
make[2]: Leaving directory '/build/source/gen'
make[1]: *** [Makefile:66: firebird] Error 2
make[1]: Leaving directory '/build/source/gen'
make: *** [Makefile:6: firebird] Error 2
error: builder for '/nix/store/yvsk8b8m0053hfa0b3ggg4dm78r6a6v3-firebird-3.0.12.drv' failed with exit code 2;
```
Maybe needs an icu version change?
