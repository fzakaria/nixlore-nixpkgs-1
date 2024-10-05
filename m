From: "Markus Kowalewski" <markus.kowalewski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 005/100] amd-libflame: apply nixfmt
Date: Sat, 05 Oct 2024 20:10:29 +0000
Message-ID: <346723.patch.36652974df50@nixpkgs.nixlore.dev>
In-Reply-To: <346723@nixpkgs.nixlore.dev>
References: <346723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346723/commits/36652974df506179a10792affa30d02b33b769da
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/math/amd-libflame/default.nix     | 61 +++++++++++--------
 1 file changed, 36 insertions(+), 25 deletions(-)

diff --git a/pkgs/development/libraries/science/math/amd-libflame/default.nix b/pkgs/development/libraries/science/math/amd-libflame/default.nix
index 2a49dbe7c429..6022742e05fc 100644
--- a/pkgs/development/libraries/science/math/amd-libflame/default.nix
+++ b/pkgs/development/libraries/science/math/amd-libflame/default.nix
@@ -1,15 +1,16 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, cmake
-, gfortran
-, python3
-, amd-blis
-, aocl-utils
-
-, withOpenMP ? true
-, blas64 ? false
-, withAMDOpt ? true
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  gfortran,
+  python3,
+  amd-blis,
+  aocl-utils,
+
+  withOpenMP ? true,
+  blas64 ? false,
+  withAMDOpt ? true,
 }:
 
 stdenv.mkDerivation rec {
@@ -30,22 +31,32 @@ stdenv.mkDerivation rec {
     substituteInPlace CMakeLists.txt --replace '-mtune=native' ""
   '';
 
-  passthru = { inherit blas64; };
+  passthru = {
+    inherit blas64;
+  };
 
-  nativeBuildInputs = [ cmake gfortran python3 ];
+  nativeBuildInputs = [
+    cmake
+    gfortran
+    python3
+  ];
 
-  buildInputs = [ amd-blis aocl-utils ];
+  buildInputs = [
+    amd-blis
+    aocl-utils
+  ];
 
-  cmakeFlags = [
-    "-DLIBAOCLUTILS_LIBRARY_PATH=${lib.getLib aocl-utils}/lib/libaoclutils${stdenv.hostPlatform.extensions.sharedLibrary}"
-    "-DLIBAOCLUTILS_INCLUDE_PATH=${lib.getDev aocl-utils}/include"
-    "-DENABLE_BUILTIN_LAPACK2FLAME=ON"
-    "-DENABLE_CBLAS_INTERFACES=ON"
-    "-DENABLE_EXT_LAPACK_INTERFACE=ON"
-  ]
-  ++ lib.optional (!withOpenMP) "-DENABLE_MULTITHREADING=OFF"
-  ++ lib.optional blas64 "-DENABLE_ILP64=ON"
-  ++ lib.optional withAMDOpt "-DENABLE_AMD_OPT=ON";
+  cmakeFlags =
+    [
+      "-DLIBAOCLUTILS_LIBRARY_PATH=${lib.getLib aocl-utils}/lib/libaoclutils${stdenv.hostPlatform.extensions.sharedLibrary}"
+      "-DLIBAOCLUTILS_INCLUDE_PATH=${lib.getDev aocl-utils}/include"
+      "-DENABLE_BUILTIN_LAPACK2FLAME=ON"
+      "-DENABLE_CBLAS_INTERFACES=ON"
+      "-DENABLE_EXT_LAPACK_INTERFACE=ON"
+    ]
+    ++ lib.optional (!withOpenMP) "-DENABLE_MULTITHREADING=OFF"
+    ++ lib.optional blas64 "-DENABLE_ILP64=ON"
+    ++ lib.optional withAMDOpt "-DENABLE_AMD_OPT=ON";
 
   postInstall = ''
     ln -s $out/lib/libflame.so $out/lib/liblapack.so.3
