From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.python-mapnik: drop nose dependency
Date: Sat, 27 Jul 2024 18:45:56 +0000
Message-ID: <330432.c2254225407@nixpkgs.nixlore.dev>
In-Reply-To: <330432@nixpkgs.nixlore.dev>
References: <330432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330432#issuecomment-2254225407
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using the following changes:
```diff
diff --git a/pkgs/development/python-modules/python-mapnik/default.nix b/pkgs/development/python-modules/python-mapnik/default.nix
index e74607e83a48..3f6987a4208e 100644
--- a/pkgs/development/python-modules/python-mapnik/default.nix
+++ b/pkgs/development/python-modules/python-mapnik/default.nix
@@ -5,6 +5,7 @@
   substituteAll,
   isPyPy,
   python,
+  setuptools,
   pillow,
   pycairo,
   pkg-config,
@@ -24,18 +25,19 @@
   pytestCheckHook,
   darwin,
   sparsehash,
+  pybind11
 }:
 
 buildPythonPackage rec {
   pname = "python-mapnik";
   version = "3.0.16-unstable-2024-02-22";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "mapnik";
     repo = "python-mapnik";
-    rev = "5ab32f0209909cc98c26e1d86ce0c8ef29a9bf3d";
-    hash = "sha256-OqijA1WcyBcyWO8gntqp+xNIaV1Jqa0n1eMDip2OCvY=";
+    rev = "248003c9da0de1ec7996cebd007c982f9875f2a3";
+    hash = "sha256-CsEy0BoV3OuSTtJiv22+d0YueaNV/Llfvtx3hEqsFpI=";
     # Only needed for test data
     fetchSubmodules = true;
   };
@@ -47,19 +49,18 @@ buildPythonPackage rec {
       src = ./find-libmapnik.patch;
       libmapnik = "${mapnik}/lib";
     })
-    # Use `std::optional` rather than `boost::optional`
-    # https://github.com/mapnik/python-mapnik/commit/e9f88a95a03dc081826a69da67bbec3e4cccd5eb
-    ./python-mapnik_std_optional.patch
   ];
 
   stdenv = if python.stdenv.isDarwin then darwin.apple_sdk_11_0.stdenv else python.stdenv;
 
+  build-system = [ setuptools ];
+
   nativeBuildInputs = [
     mapnik # for mapnik_config
     pkg-config
   ];
 
-  buildInputs = [
+  dependencies = [
     mapnik
     boost
     cairo
@@ -74,6 +75,7 @@ buildPythonPackage rec {
     libxml2
     sqlite
     sparsehash
+    pybind11
   ];
 
   propagatedBuildInputs = [
diff --git a/pkgs/development/python-modules/python-mapnik/find-libmapnik.patch b/pkgs/development/python-modules/python-mapnik/find-libmapnik.patch
index cec557a2940a..ca8f7e94d972 100644
--- a/pkgs/development/python-modules/python-mapnik/find-libmapnik.patch
+++ b/pkgs/development/python-modules/python-mapnik/find-libmapnik.patch
@@ -14,17 +14,17 @@ index 0f94826b6..3cceb4546 100644
  if 'uninstall' not in COMMAND_LINE_TARGETS:
      pymapniklib = env.Install(target_path,_mapnik)
 diff --git a/setup.py b/setup.py
-index 9985da5a2..5a03a1ec8 100755
+index 9b73f0139..c9d14d98a 100755
 --- a/setup.py
 +++ b/setup.py
-@@ -118,8 +118,8 @@ linkflags.extend(check_output([mapnik_config, '--libs']).split(' '))
+@@ -18,8 +18,8 @@ linkflags.extend(check_output([mapnik_config, '--libs']).split(' '))
  linkflags.extend(check_output([mapnik_config, '--ldflags']).split(' '))
  linkflags.extend(check_output([mapnik_config, '--dep-libs']).split(' '))
  linkflags.extend([
--'-lmapnik-wkt',
--'-lmapnik-json',
-+'-lmapnikwkt',
-+'-lmapnikjson',
- ] + ['-l%s' % i for i in get_boost_library_names()])
+-    '-lmapnik-wkt',
+-    '-lmapnik-json',
++    '-lmapnikwkt',
++    '-lmapnikjson',
+ ])
  
  # Dynamically make the mapnik/paths.py file
```
I get the following compile error:
```
In file included from /nix/store/zcy9dhj0iqm068kgqsnz3lj9kvrx9l6c-mapnik-4.0.0/include/mapnik/datasource.hpp:28,
                 from src/mapnik_datasource.cpp:26:
/nix/store/zcy9dhj0iqm068kgqsnz3lj9kvrx9l6c-mapnik-4.0.0/include/mapnik/params.hpp: In instantiation of ‘mapnik::value_holder::value_holder(T&&) [with T = long long int]’:
src/mapnik_value_converter.hpp:183:42:   required from here
/nix/store/zcy9dhj0iqm068kgqsnz3lj9kvrx9l6c-mapnik-4.0.0/include/mapnik/params.hpp:58:49: error: no matching function for call to ‘mapbox::util::variant<mapnik::value_null, long int, double, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, bool>::variant(long long int)’
   58 |         : value_holder_base(std::forward<T>(obj))
      |                                                 ^
In file included from /nix/store/zcy9dhj0iqm068kgqsnz3lj9kvrx9l6c-mapnik-4.0.0/include/mapnik/util/variant.hpp:27,
                 from /nix/store/zcy9dhj0iqm068kgqsnz3lj9kvrx9l6c-mapnik-4.0.0/include/mapnik/params.hpp:29:
/nix/store/zcy9dhj0iqm068kgqsnz3lj9kvrx9l6c-mapnik-4.0.0/include/mapbox/variant.hpp:560:20: note: candidate: ‘template<class T, class Traits, class Enable> mapbox::util::variant<Types>::variant(T&&) [with Traits = T; Enable = Traits; Types = {mapnik::value_null, long int, double, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, bool}]’
  560 |     VARIANT_INLINE variant(T&& val) noexcept(std::is_nothrow_constructible<typename Traits::target_type, T&&>::value)
      |                    ^~~~~~~
/nix/store/zcy9dhj0iqm068kgqsnz3lj9kvrx9l6c-mapnik-4.0.0/include/mapbox/variant.hpp:560:20: note:   template argument deduction/substitution failed:
/nix/store/zcy9dhj0iqm068kgqsnz3lj9kvrx9l6c-mapnik-4.0.0/include/mapbox/variant.hpp:559:15: error: no type named ‘type’ in ‘struct std::enable_if<false, void>’
  559 |               typename Enable = typename std::enable_if<Traits::is_valid && !std::is_same<variant<Types...>, typename Traits::value_type>::value>::type >
      |               ^~~~~~~~
/nix/store/zcy9dhj0iqm068kgqsnz3lj9kvrx9l6c-mapnik-4.0.0/include/mapbox/variant.hpp:572:20: note: candidate: ‘mapbox::util::variant<Types>::variant(mapbox::util::variant<Types>&&) [with Types = {mapnik::value_null, long int, double, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, bool}]’
  572 |     VARIANT_INLINE variant(variant<Types...>&& old)
      |                    ^~~~~~~
/nix/store/zcy9dhj0iqm068kgqsnz3lj9kvrx9l6c-mapnik-4.0.0/include/mapbox/variant.hpp:572:48: note:   no known conversion for argument 1 from ‘long long int’ to ‘mapbox::util::variant<mapnik::value_null, long int, double, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, bool>&&’
  572 |     VARIANT_INLINE variant(variant<Types...>&& old)
      |                            ~~~~~~~~~~~~~~~~~~~~^~~
/nix/store/zcy9dhj0iqm068kgqsnz3lj9kvrx9l6c-mapnik-4.0.0/include/mapbox/variant.hpp:566:20: note: candidate: ‘mapbox::util::variant<Types>::variant(const mapbox::util::variant<Types>&) [with Types = {mapnik::value_null, long int, double, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, bool}]’
  566 |     VARIANT_INLINE variant(variant<Types...> const& old)
      |                    ^~~~~~~
/nix/store/zcy9dhj0iqm068kgqsnz3lj9kvrx9l6c-mapnik-4.0.0/include/mapbox/variant.hpp:566:53: note:   no known conversion for argument 1 from ‘long long int’ to ‘const mapbox::util::variant<mapnik::value_null, long int, double, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, bool>&’
  566 |     VARIANT_INLINE variant(variant<Types...> const& old)
      |                            ~~~~~~~~~~~~~~~~~~~~~~~~~^~~
/nix/store/zcy9dhj0iqm068kgqsnz3lj9kvrx9l6c-mapnik-4.0.0/include/mapbox/variant.hpp:554:20: note: candidate: ‘mapbox::util::variant<Types>::variant(mapbox::util::no_init) [with Types = {mapnik::value_null, long int, double, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, bool}]’
  554 |     VARIANT_INLINE variant(no_init) noexcept
      |                    ^~~~~~~
/nix/store/zcy9dhj0iqm068kgqsnz3lj9kvrx9l6c-mapnik-4.0.0/include/mapbox/variant.hpp:554:28: note:   no known conversion for argument 1 from ‘long long int’ to ‘mapbox::util::no_init’
  554 |     VARIANT_INLINE variant(no_init) noexcept
      |                            ^~~~~~~
/nix/store/zcy9dhj0iqm068kgqsnz3lj9kvrx9l6c-mapnik-4.0.0/include/mapbox/variant.hpp:547:20: note: candidate: ‘mapbox::util::variant<Types>::variant() [with Types = {mapnik::value_null, long int, double, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, bool}]’
  547 |     VARIANT_INLINE variant() noexcept(std::is_nothrow_default_constructible<first_type>::value)
      |                    ^~~~~~~
/nix/store/zcy9dhj0iqm068kgqsnz3lj9kvrx9l6c-mapnik-4.0.0/include/mapbox/variant.hpp:547:20: note:   candidate expects 0 arguments, 1 provided
error: command '/nix/store/kp2j7yn0wzwq5piy494r54dafrh83s6s-gcc-wrapper-13.3.0/bin/g++' failed with exit code 1

ERROR Backend subprocess exited when trying to invoke build_wheel
```
