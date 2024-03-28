From: "Winter" <winter@winter.cafe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] toml11: enable tests
Date: Thu, 28 Mar 2024 01:40:05 +0000
Message-ID: <299625.patch.fd76762db971@nixpkgs.nixlore.dev>
In-Reply-To: <299625@nixpkgs.nixlore.dev>
References: <299625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299625/commits/fd76762db971d322307a0ce624e365cc922ca094
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/toml11/default.nix | 30 ++++++++++++++++++-
 .../toml11/disable-werror-in-tests.patch      | 22 ++++++++++++++
 2 files changed, 51 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/development/libraries/toml11/disable-werror-in-tests.patch

diff --git a/pkgs/development/libraries/toml11/default.nix b/pkgs/development/libraries/toml11/default.nix
index e0190c2abf26..aa93039da650 100644
--- a/pkgs/development/libraries/toml11/default.nix
+++ b/pkgs/development/libraries/toml11/default.nix
@@ -3,8 +3,17 @@
 , fetchFromGitHub
 , fetchpatch
 , cmake
+, boost
 }:
 
+let
+  tomlSpecRepo = fetchFromGitHub {
+    owner = "toml-lang";
+    repo = "toml";
+    rev = "v0.5.0";
+    hash = "sha256-qKNoUlZn8jlPSugy4NckLUNYDiT1uMKcNLxbgaXVYco=";
+  };
+in
 stdenv.mkDerivation (finalAttrs: {
   pname = "toml11";
   version = "3.8.1";
@@ -26,12 +35,32 @@ stdenv.mkDerivation (finalAttrs: {
       revert = true;
       hash = "sha256-G+B4GibUvpSwosKxUa8UtQ6h3wNXAHnZySPkQoXGSTI=";
     })
+
+    # toml11 emits some warnings on some systems when compiled with the flags that the tests set, so instead of patching
+    # out the causes of the warnings, let's go the easy route and stop setting -Werror
+    ./disable-werror-in-tests.patch
   ];
 
+  postPatch = ''
+    mkdir -p build/tests
+    ln -s ${tomlSpecRepo} build/tests/toml
+  '';
+
   nativeBuildInputs = [
     cmake
   ];
 
+  checkInputs = [
+    boost
+  ];
+
+  cmakeFlags = [
+    (lib.cmakeBool "toml11_BUILD_TEST" finalAttrs.doCheck)
+    (lib.cmakeBool "CMAKE_VERBOSE_MAKEFILE" true)
+  ];
+
+  doCheck = true;
+
   meta = with lib; {
     homepage = "https://github.com/ToruNiina/toml11";
     description = "TOML for Modern C++";
@@ -57,4 +86,3 @@ stdenv.mkDerivation (finalAttrs: {
     platforms = platforms.unix;
   };
 })
-# TODO [ AndersonTorres ]: tests
diff --git a/pkgs/development/libraries/toml11/disable-werror-in-tests.patch b/pkgs/development/libraries/toml11/disable-werror-in-tests.patch
new file mode 100644
index 000000000000..dafb8676466f
--- /dev/null
+++ b/pkgs/development/libraries/toml11/disable-werror-in-tests.patch
@@ -0,0 +1,22 @@
+diff --git a/tests/CMakeLists.txt b/tests/CMakeLists.txt
+index 332eaa8..7264ad1 100644
+--- a/tests/CMakeLists.txt
++++ b/tests/CMakeLists.txt
+@@ -58,7 +58,6 @@ set(TEST_NAMES
+ CHECK_CXX_COMPILER_FLAG("-Wall"      COMPILER_SUPPORTS_WALL)
+ CHECK_CXX_COMPILER_FLAG("-Wextra"    COMPILER_SUPPORTS_WEXTRA)
+ CHECK_CXX_COMPILER_FLAG("-Wpedantic" COMPILER_SUPPORTS_WPEDANTIC)
+-CHECK_CXX_COMPILER_FLAG("-Werror"    COMPILER_SUPPORTS_WERROR)
+ 
+ CHECK_CXX_COMPILER_FLAG("-Wsign-conversion"     COMPILER_SUPPORTS_WSIGN_CONVERSION)
+ CHECK_CXX_COMPILER_FLAG("-Wconversion"          COMPILER_SUPPORTS_WCONVERSION)
+@@ -156,9 +155,6 @@ endif()
+ if(COMPILER_SUPPORTS_WPEDANTIC)
+     set(CMAKE_CXX_FLAGS "${CMAKE_CXX_FLAGS} -Wpedantic")
+ endif()
+-if(COMPILER_SUPPORTS_WERROR)
+-    set(CMAKE_CXX_FLAGS "${CMAKE_CXX_FLAGS} -Werror")
+-endif()
+ if(COMPILER_SUPPORTS_WSHADOW)
+     set(CMAKE_CXX_FLAGS "${CMAKE_CXX_FLAGS} -Wshadow")
+ endif()
