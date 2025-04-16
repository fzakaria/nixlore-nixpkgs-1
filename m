From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] catboost: 1.2.7 -> 1.2.8
Date: Wed, 16 Apr 2025 00:45:59 +0000
Message-ID: <399028.patch.1c28f2447391@nixpkgs.nixlore.dev>
In-Reply-To: <399028@nixpkgs.nixlore.dev>
References: <399028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399028/commits/1c28f24473910902193217a5bc9237c63f4e58d4
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/catboost/catboost/compare/refs/tags/v1.2.7...v1.2.8

Changelog: https://github.com/catboost/catboost/blob/v1.2.8/RELEASE.md
---
 pkgs/by-name/ca/catboost/package.nix          | 28 ++++++-------
 pkgs/by-name/ca/catboost/remove-conan.patch   | 39 -------------------
 .../python-modules/catboost/default.nix       |  6 +--
 pkgs/top-level/python-packages.nix            |  2 +-
 4 files changed, 16 insertions(+), 59 deletions(-)
 delete mode 100644 pkgs/by-name/ca/catboost/remove-conan.patch

diff --git a/pkgs/by-name/ca/catboost/package.nix b/pkgs/by-name/ca/catboost/package.nix
index d79ad9ef84cb..43fdc298c265 100644
--- a/pkgs/by-name/ca/catboost/package.nix
+++ b/pkgs/by-name/ca/catboost/package.nix
@@ -4,11 +4,10 @@
   fetchFromGitHub,
   cmake,
   cctools,
-  libiconv,
   llvmPackages,
   ninja,
   openssl,
-  python3Packages,
+  python3,
   ragel,
   yasm,
   zlib,
@@ -24,19 +23,15 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "catboost";
-  version = "1.2.7";
+  version = "1.2.8";
 
   src = fetchFromGitHub {
     owner = "catboost";
     repo = "catboost";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-I3geFdVQ1Pm61eRXi+ueaxel3QRb8EJV9f4zV2Q7kk4=";
+    hash = "sha256-TsBob9vxFqE4HxuvEpjIbyc3deOpU+gDl4ysn6I+DNY=";
   };
 
-  patches = [
-    ./remove-conan.patch
-  ];
-
   postPatch = ''
     substituteInPlace cmake/common.cmake \
       --replace-fail  "\''${RAGEL_BIN}" "${ragel}/bin/ragel" \
@@ -44,7 +39,7 @@ stdenv.mkDerivation (finalAttrs: {
 
     shopt -s globstar
     for cmakelists in **/CMakeLists.*; do
-      sed -i "s/OpenSSL::OpenSSL/OpenSSL::SSL/g" $cmakelists
+      sed -i "s/openssl::openssl/OpenSSL::SSL/g" $cmakelists
       ${lib.optionalString (cudaPackages.cudaOlder "11.8") ''
         sed -i 's/-gencode=arch=compute_89,code=sm_89//g' $cmakelists
         sed -i 's/-gencode=arch=compute_90,code=sm_90//g' $cmakelists
@@ -62,7 +57,7 @@ stdenv.mkDerivation (finalAttrs: {
       cmake
       llvmPackages.bintools
       ninja
-      (python3Packages.python.withPackages (ps: with ps; [ six ]))
+      python3
       ragel
       yasm
     ]
@@ -71,6 +66,14 @@ stdenv.mkDerivation (finalAttrs: {
     ]
     ++ lib.optionals cudaSupport [
       cudaPackages.cuda_nvcc
+    ]
+    ++ lib.optionals pythonSupport [
+      (python3.withPackages (
+        ps: with ps; [
+          cython
+          numpy
+        ]
+      ))
     ];
 
   buildInputs =
@@ -78,9 +81,6 @@ stdenv.mkDerivation (finalAttrs: {
       openssl
       zlib
     ]
-    ++ lib.optionals stdenv.hostPlatform.isDarwin [
-      libiconv
-    ]
     ++ lib.optionals cudaSupport [
       cudaPackages.cuda_cudart
       cudaPackages.cuda_cccl
@@ -132,7 +132,7 @@ stdenv.mkDerivation (finalAttrs: {
       library, used for ranking, classification, regression and other machine
       learning tasks for Python, R, Java, C++. Supports computation on CPU and GPU.
     '';
-    changelog = "https://github.com/catboost/catboost/releases/tag/v${finalAttrs.version}";
+    changelog = "https://github.com/catboost/catboost/blob/${finalAttrs.src.tag}/RELEASE.md";
     license = lib.licenses.asl20;
     platforms = lib.platforms.unix;
     homepage = "https://catboost.ai";
diff --git a/pkgs/by-name/ca/catboost/remove-conan.patch b/pkgs/by-name/ca/catboost/remove-conan.patch
deleted file mode 100644
index 4e3ab6f436f9..000000000000
--- a/pkgs/by-name/ca/catboost/remove-conan.patch
+++ /dev/null
@@ -1,39 +0,0 @@
-diff --git a/CMakeLists.txt b/CMakeLists.txt
-index 24ffd1225a..700adcc246 100644
---- a/CMakeLists.txt
-+++ b/CMakeLists.txt
-@@ -39,7 +39,6 @@ include(cmake/global_flags.cmake)
- include(cmake/global_vars.cmake)
- include(cmake/archive.cmake)
- include(cmake/common.cmake)
--include(cmake/conan1_deprecated.cmake)
- include(cmake/cuda.cmake)
- include(cmake/cython.cmake)
- include(cmake/fbs.cmake)
-@@ -48,21 +47,6 @@ include(cmake/recursive_library.cmake)
- include(cmake/shared_libs.cmake)
- include(cmake/swig.cmake)
- 
--if (CMAKE_CROSSCOMPILING)
--  include(${PROJECT_BINARY_DIR}/conan_paths.cmake)
--else()
--  conan_cmake_autodetect(settings)
--  conan_cmake_install(
--    PATH_OR_REFERENCE ${PROJECT_SOURCE_DIR}
--    INSTALL_FOLDER ${PROJECT_BINARY_DIR}
--    BUILD missing
--    REMOTE conancenter
--    SETTINGS ${settings}
--    ENV "CONAN_CMAKE_GENERATOR=${CMAKE_GENERATOR}"
--    CONF "tools.cmake.cmaketoolchain:generator=${CMAKE_GENERATOR}"
--  )
--endif()
--
- 
- if (CMAKE_SYSTEM_NAME STREQUAL "Linux" AND CMAKE_SYSTEM_PROCESSOR STREQUAL "x86_64" AND NOT HAVE_CUDA)
-   include(CMakeLists.linux-x86_64.txt)
-@@ -93,4 +77,3 @@ elseif (ANDROID AND CMAKE_ANDROID_ARCH STREQUAL "x86")
- elseif (ANDROID AND CMAKE_ANDROID_ARCH STREQUAL "x86_64")
-   include(CMakeLists.android-x86_64.txt)
- endif()
--
diff --git a/pkgs/development/python-modules/catboost/default.nix b/pkgs/development/python-modules/catboost/default.nix
index 5bb4e58d151e..d0fc77b70038 100644
--- a/pkgs/development/python-modules/catboost/default.nix
+++ b/pkgs/development/python-modules/catboost/default.nix
@@ -22,6 +22,7 @@ buildPythonPackage rec {
     pname
     version
     src
+    meta
     ;
   pyproject = true;
 
@@ -54,9 +55,4 @@ buildPythonPackage rec {
   doCheck = false;
 
   pythonImportsCheck = [ "catboost" ];
-
-  meta = catboost.meta // {
-    # https://github.com/catboost/catboost/issues/2671
-    broken = lib.versionAtLeast numpy.version "2";
-  };
 }
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 1ddfa14cb224..aea800d8076d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2272,7 +2272,7 @@ self: super: with self; {
   catboost = callPackage ../development/python-modules/catboost {
     catboost = pkgs.catboost.override {
       pythonSupport = true;
-      python3Packages = self;
+      python3 = python;
     };
   };
 
