From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] halide: 18.0.0 -> 19.0.0
Date: Mon, 06 Jan 2025 11:12:42 +0000
Message-ID: <371394.patch.1f7d4e6157d4@nixpkgs.nixlore.dev>
In-Reply-To: <371394@nixpkgs.nixlore.dev>
References: <371394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371394/commits/1f7d4e6157d4d738c9bf2e3dd48953b8bbe7eb38
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/halide/default.nix | 19 ++++---
 .../compilers/halide/no-fetchcontent.patch    | 54 +++++++++++++++++++
 2 files changed, 67 insertions(+), 6 deletions(-)
 create mode 100644 pkgs/development/compilers/halide/no-fetchcontent.patch

diff --git a/pkgs/development/compilers/halide/default.nix b/pkgs/development/compilers/halide/default.nix
index a21fdd937d4d..2dd07b334df6 100644
--- a/pkgs/development/compilers/halide/default.nix
+++ b/pkgs/development/compilers/halide/default.nix
@@ -14,6 +14,7 @@
   openblas,
   blas,
   lapack,
+  wabt,
   pythonSupport ? false,
   python3Packages ? null,
 }:
@@ -22,15 +23,20 @@ assert blas.implementation == "openblas" && lapack.implementation == "openblas";
 
 stdenv.mkDerivation rec {
   pname = "halide";
-  version = "18.0.0";
+  version = "19.0.0";
 
   src = fetchFromGitHub {
     owner = "halide";
     repo = "Halide";
     rev = "v${version}";
-    hash = "sha256-BPalUh9EgdCqVaWC1HoreyyRcPQc4QMIYnLrRoNDDCI=";
+    hash = "sha256-0SFGX4G6UR8NS4UsdFOb99IBq2/hEkr/Cm2p6zkIh/8=";
   };
 
+  patches = [
+    # Disable FetchContent for dependencies and use the version from nixpkgs instead
+    ./no-fetchcontent.patch
+  ];
+
   postPatch = ''
     # See https://github.com/halide/Halide/issues/7785
     substituteInPlace 'src/runtime/HalideRuntime.h' \
@@ -50,9 +56,8 @@ stdenv.mkDerivation rec {
     # v16 release (See https://github.com/halide/Halide/commit/09c5d1d19ec8e6280ccbc01a8a12decfb27226ba)
     # These tests also fail to compile on Darwin because of some missing command line options...
     "-DWITH_TEST_FUZZ=OFF"
-    # Disable FetchContent for flatbuffers and use the version from nixpkgs instead
-    "-DFLATBUFFERS_USE_FETCHCONTENT=OFF"
-    "-DPYBIND11_USE_FETCHCONTENT=OFF"
+    # TODO: make this actually work... it really should not be needed
+    (lib.cmakeFeature "CMAKE_CXX_FLAGS" "-I${stdenv.cc.cc}/lib/gcc/x86_64-unknown-linux-gnu/14.2.1/include")
   ];
 
   doCheck = true;
@@ -84,6 +89,7 @@ stdenv.mkDerivation rec {
   # to get a hint howto setup atlas instead of openblas
   buildInputs =
     [
+      flatbuffers
       llvmPackages.llvm
       llvmPackages.lld
       llvmPackages.openmp
@@ -93,6 +99,7 @@ stdenv.mkDerivation rec {
       libjpeg
       eigen
       openblas
+      wabt
     ]
     ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
       libgbm
@@ -102,7 +109,7 @@ stdenv.mkDerivation rec {
   nativeBuildInputs =
     [
       cmake
-      flatbuffers
+      # flatbuffers
     ]
     ++ lib.optionals pythonSupport [
       python3Packages.python
diff --git a/pkgs/development/compilers/halide/no-fetchcontent.patch b/pkgs/development/compilers/halide/no-fetchcontent.patch
new file mode 100644
index 000000000000..d09e71d594f5
--- /dev/null
+++ b/pkgs/development/compilers/halide/no-fetchcontent.patch
@@ -0,0 +1,54 @@
+diff --git a/cmake/dependencies.cmake b/cmake/dependencies.cmake
+index 2ec0205..c63faed 100644
+--- a/cmake/dependencies.cmake
++++ b/cmake/dependencies.cmake
+@@ -1,25 +1,8 @@
+-include(FetchContent)
++find_package(flatbuffers)
++add_library(Halide_flatbuffers ALIAS flatbuffers::flatbuffers)
+ 
+-FetchContent_Declare(
+-    flatbuffers
+-    GIT_REPOSITORY https://github.com/google/flatbuffers.git
+-    GIT_TAG 0100f6a5779831fa7a651e4b67ef389a8752bd9b # v23.5.26
+-    GIT_SHALLOW TRUE
+-)
+-
+-FetchContent_Declare(
+-    pybind11
+-    GIT_REPOSITORY https://github.com/pybind/pybind11.git
+-    GIT_TAG 5b0a6fc2017fcc176545afe3e09c9f9885283242 # v2.10.4
+-    GIT_SHALLOW TRUE
+-)
+-
+-FetchContent_Declare(
+-    wabt
+-    GIT_REPOSITORY https://github.com/WebAssembly/wabt.git
+-    GIT_TAG 3e826ecde1adfba5f88d10d361131405637e65a3 # 1.0.36
+-    GIT_SHALLOW TRUE
+-)
++find_package(pybind11)
++find_package(wabt 1.0.36)
+ 
+ macro(Halide_provide_dependency method dep_name)
+     set(${dep_name}_FOUND 1)
+@@ -42,7 +25,6 @@ macro(Halide_provide_dependency method dep_name)
+ 
+     if (${dep_name}_FOUND)
+         list(APPEND Halide_provide_dependency_args "${method}" "${dep_name}")
+-        FetchContent_MakeAvailable(${dep_name})
+         list(POP_BACK Halide_provide_dependency_args method dep_name)
+ 
+         ## Patches for broken packages
+diff --git a/src/CMakeLists.txt b/src/CMakeLists.txt
+index 65a7046..758728d 100644
+--- a/src/CMakeLists.txt
++++ b/src/CMakeLists.txt
+@@ -593,7 +593,6 @@ if (MSVC AND Halide_WASM_BACKEND STREQUAL "wabt")
+ endif ()
+ 
+ if (Halide_WASM_BACKEND STREQUAL "wabt")
+-    find_package(wabt 1.0.36 REQUIRED)
+     _Halide_pkgdep(wabt)
+ 
+     if (Halide_BUNDLE_STATIC)
