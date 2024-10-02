From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] luaformatter: move to by-name
Date: Wed, 02 Oct 2024 04:27:34 +0000
Message-ID: <345839.patch.a50c6b51edc0@nixpkgs.nixlore.dev>
In-Reply-To: <345839@nixpkgs.nixlore.dev>
References: <345839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345839/commits/a50c6b51edc0c7c19581b10879efdf63f4873681
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../lu/luaformatter/fix-lib-paths.patch       | 67 +++++++++++++++++++
 pkgs/by-name/lu/luaformatter/package.nix      | 53 +++++++++++++++
 .../tools/luaformatter/default.nix            | 53 ---------------
 .../tools/luaformatter/fix-lib-paths.patch    | 67 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 5 files changed, 120 insertions(+), 122 deletions(-)
 create mode 100644 pkgs/by-name/lu/luaformatter/fix-lib-paths.patch
 create mode 100644 pkgs/by-name/lu/luaformatter/package.nix
 delete mode 100644 pkgs/development/tools/luaformatter/default.nix
 delete mode 100644 pkgs/development/tools/luaformatter/fix-lib-paths.patch

diff --git a/pkgs/by-name/lu/luaformatter/fix-lib-paths.patch b/pkgs/by-name/lu/luaformatter/fix-lib-paths.patch
new file mode 100644
index 000000000000..610a313ca27c
--- /dev/null
+++ b/pkgs/by-name/lu/luaformatter/fix-lib-paths.patch
@@ -0,0 +1,67 @@
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index 4a21b94..0ac7911 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -67,10 +67,10 @@ endif()
+ 
+ include_directories(
+   ${PROJECT_SOURCE_DIR}/generated/
+-  ${PROJECT_SOURCE_DIR}/third_party/
+-  ${PROJECT_SOURCE_DIR}/third_party/Catch2/single_include
+-  ${PROJECT_SOURCE_DIR}/third_party/yaml-cpp/include
+-  ${PROJECT_SOURCE_DIR}/third_party/antlr4/runtime/Cpp/runtime/src
++  @libargs@/include
++  @catch2@/include
++  @yaml-cpp@/include
++  @antlr4RuntimeCpp@/include/antlr4-runtime
+   ${PROJECT_SOURCE_DIR}/src/
+   )
+ 
+@@ -92,9 +92,6 @@ file(GLOB_RECURSE yaml-cpp-src
+   ${PROJECT_SOURCE_DIR}/third_party/yaml-cpp/src/*.cpp
+   )
+ 
+-add_library (antlr4-cpp-runtime ${antlr4-cpp-src})
+-add_library (yaml-cpp ${yaml-cpp-src})
+-
+ add_executable(lua-format ${src_dir} src/main.cpp)
+ 
+ if(WIN32)
+@@ -104,7 +101,7 @@ endif()
+ 
+ set_target_properties(lua-format PROPERTIES LINKER_LANGUAGE CXX)
+ 
+-target_link_libraries(lua-format yaml-cpp antlr4-cpp-runtime ${extra-libs})
++target_link_libraries(lua-format yaml-cpp antlr4-runtime ${extra-libs})
+ 
+ install(TARGETS lua-format
+   RUNTIME DESTINATION bin
+@@ -135,7 +132,7 @@ if(BUILD_TESTS)
+   endif()
+ 
+   target_compile_definitions(lua-format-test PUBLIC PROJECT_PATH="${PROJECT_SOURCE_DIR}")
+-  target_link_libraries(lua-format-test yaml-cpp antlr4-cpp-runtime ${extra-libs})
++  target_link_libraries(lua-format-test yaml-cpp antlr4-runtime ${extra-libs})
+ 
+   add_test(NAME args COMMAND lua-format-test [args])
+   add_test(NAME config COMMAND lua-format-test [config])
+diff --git a/src/main.cpp b/src/main.cpp
+index 38962a2..332aad6 100644
+--- a/src/main.cpp
++++ b/src/main.cpp
+@@ -1,4 +1,4 @@
+-#include <args/args.hxx>
++#include <args.hxx>
+ #include <cstdlib>
+ #include <fstream>
+ #include <iostream>
+diff --git a/test/test_args.cpp b/test/test_args.cpp
+index 69a5746..b988d00 100644
+--- a/test/test_args.cpp
++++ b/test/test_args.cpp
+@@ -1,4 +1,4 @@
+-#include <args/args.hxx>
++#include <args.hxx>
+ #include <catch2/catch.hpp>
+ #include <iostream>
+ #include <tuple>
diff --git a/pkgs/by-name/lu/luaformatter/package.nix b/pkgs/by-name/lu/luaformatter/package.nix
new file mode 100644
index 000000000000..963d00991bc5
--- /dev/null
+++ b/pkgs/by-name/lu/luaformatter/package.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  substituteAll,
+  antlr4_9,
+  libargs,
+  catch2,
+  cmake,
+  yaml-cpp,
+}:
+let
+  antlr4 = antlr4_9;
+in
+stdenv.mkDerivation rec {
+  pname = "luaformatter";
+  version = "1.3.6";
+
+  src = fetchFromGitHub {
+    owner = "Koihik";
+    repo = "LuaFormatter";
+    rev = version;
+    sha256 = "14l1f9hrp6m7z3cm5yl0njba6gfixzdirxjl8nihp9val0685vm0";
+  };
+
+  patches = [
+    (substituteAll {
+      src = ./fix-lib-paths.patch;
+      antlr4RuntimeCpp = antlr4.runtime.cpp.dev;
+      inherit libargs catch2 yaml-cpp;
+    })
+  ];
+
+  nativeBuildInputs = [ cmake ];
+
+  buildInputs = [
+    antlr4.runtime.cpp
+    yaml-cpp
+  ];
+
+  env.NIX_CFLAGS_COMPILE = lib.optionalString (
+    stdenv.isDarwin && stdenv.isx86_64
+  ) "-D_LIBCPP_HAS_NO_LIBRARY_ALIGNED_ALLOCATION=1";
+
+  meta = with lib; {
+    description = "Code formatter for Lua";
+    homepage = "https://github.com/Koihik/LuaFormatter";
+    license = licenses.asl20;
+    platforms = platforms.all;
+    maintainers = with maintainers; [ figsoda ];
+    mainProgram = "lua-format";
+  };
+}
diff --git a/pkgs/development/tools/luaformatter/default.nix b/pkgs/development/tools/luaformatter/default.nix
deleted file mode 100644
index 963d00991bc5..000000000000
--- a/pkgs/development/tools/luaformatter/default.nix
+++ /dev/null
@@ -1,53 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  substituteAll,
-  antlr4_9,
-  libargs,
-  catch2,
-  cmake,
-  yaml-cpp,
-}:
-let
-  antlr4 = antlr4_9;
-in
-stdenv.mkDerivation rec {
-  pname = "luaformatter";
-  version = "1.3.6";
-
-  src = fetchFromGitHub {
-    owner = "Koihik";
-    repo = "LuaFormatter";
-    rev = version;
-    sha256 = "14l1f9hrp6m7z3cm5yl0njba6gfixzdirxjl8nihp9val0685vm0";
-  };
-
-  patches = [
-    (substituteAll {
-      src = ./fix-lib-paths.patch;
-      antlr4RuntimeCpp = antlr4.runtime.cpp.dev;
-      inherit libargs catch2 yaml-cpp;
-    })
-  ];
-
-  nativeBuildInputs = [ cmake ];
-
-  buildInputs = [
-    antlr4.runtime.cpp
-    yaml-cpp
-  ];
-
-  env.NIX_CFLAGS_COMPILE = lib.optionalString (
-    stdenv.isDarwin && stdenv.isx86_64
-  ) "-D_LIBCPP_HAS_NO_LIBRARY_ALIGNED_ALLOCATION=1";
-
-  meta = with lib; {
-    description = "Code formatter for Lua";
-    homepage = "https://github.com/Koihik/LuaFormatter";
-    license = licenses.asl20;
-    platforms = platforms.all;
-    maintainers = with maintainers; [ figsoda ];
-    mainProgram = "lua-format";
-  };
-}
diff --git a/pkgs/development/tools/luaformatter/fix-lib-paths.patch b/pkgs/development/tools/luaformatter/fix-lib-paths.patch
deleted file mode 100644
index 610a313ca27c..000000000000
--- a/pkgs/development/tools/luaformatter/fix-lib-paths.patch
+++ /dev/null
@@ -1,67 +0,0 @@
-diff --git a/CMakeLists.txt b/CMakeLists.txt
-index 4a21b94..0ac7911 100644
---- a/CMakeLists.txt
-+++ b/CMakeLists.txt
-@@ -67,10 +67,10 @@ endif()
- 
- include_directories(
-   ${PROJECT_SOURCE_DIR}/generated/
--  ${PROJECT_SOURCE_DIR}/third_party/
--  ${PROJECT_SOURCE_DIR}/third_party/Catch2/single_include
--  ${PROJECT_SOURCE_DIR}/third_party/yaml-cpp/include
--  ${PROJECT_SOURCE_DIR}/third_party/antlr4/runtime/Cpp/runtime/src
-+  @libargs@/include
-+  @catch2@/include
-+  @yaml-cpp@/include
-+  @antlr4RuntimeCpp@/include/antlr4-runtime
-   ${PROJECT_SOURCE_DIR}/src/
-   )
- 
-@@ -92,9 +92,6 @@ file(GLOB_RECURSE yaml-cpp-src
-   ${PROJECT_SOURCE_DIR}/third_party/yaml-cpp/src/*.cpp
-   )
- 
--add_library (antlr4-cpp-runtime ${antlr4-cpp-src})
--add_library (yaml-cpp ${yaml-cpp-src})
--
- add_executable(lua-format ${src_dir} src/main.cpp)
- 
- if(WIN32)
-@@ -104,7 +101,7 @@ endif()
- 
- set_target_properties(lua-format PROPERTIES LINKER_LANGUAGE CXX)
- 
--target_link_libraries(lua-format yaml-cpp antlr4-cpp-runtime ${extra-libs})
-+target_link_libraries(lua-format yaml-cpp antlr4-runtime ${extra-libs})
- 
- install(TARGETS lua-format
-   RUNTIME DESTINATION bin
-@@ -135,7 +132,7 @@ if(BUILD_TESTS)
-   endif()
- 
-   target_compile_definitions(lua-format-test PUBLIC PROJECT_PATH="${PROJECT_SOURCE_DIR}")
--  target_link_libraries(lua-format-test yaml-cpp antlr4-cpp-runtime ${extra-libs})
-+  target_link_libraries(lua-format-test yaml-cpp antlr4-runtime ${extra-libs})
- 
-   add_test(NAME args COMMAND lua-format-test [args])
-   add_test(NAME config COMMAND lua-format-test [config])
-diff --git a/src/main.cpp b/src/main.cpp
-index 38962a2..332aad6 100644
---- a/src/main.cpp
-+++ b/src/main.cpp
-@@ -1,4 +1,4 @@
--#include <args/args.hxx>
-+#include <args.hxx>
- #include <cstdlib>
- #include <fstream>
- #include <iostream>
-diff --git a/test/test_args.cpp b/test/test_args.cpp
-index 69a5746..b988d00 100644
---- a/test/test_args.cpp
-+++ b/test/test_args.cpp
-@@ -1,4 +1,4 @@
--#include <args/args.hxx>
-+#include <args.hxx>
- #include <catch2/catch.hpp>
- #include <iostream>
- #include <tuple>
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 12aace53e661..1f5aec1bf74f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -18081,8 +18081,6 @@ with pkgs;
 
   lttv = callPackage ../development/tools/misc/lttv { };
 
-  luaformatter = callPackage ../development/tools/luaformatter { };
-
   lurk = callPackage ../development/tools/lurk { };
 
   maizzle = callPackage ../development/tools/maizzle { };
