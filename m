From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] zfp: nixfmt
Date: Wed, 30 Oct 2024 10:22:15 +0000
Message-ID: <352340.patch.412f8116f9d4@nixpkgs.nixlore.dev>
In-Reply-To: <352340@nixpkgs.nixlore.dev>
References: <352340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352340/commits/412f8116f9d429ee17aafe2db2529a67142bd704
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zf/zfp/package.nix | 43 ++++++++++++++++++++++++---------
 1 file changed, 31 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/zf/zfp/package.nix b/pkgs/by-name/zf/zfp/package.nix
index 8df75d48eb56..db675acd3712 100644
--- a/pkgs/by-name/zf/zfp/package.nix
+++ b/pkgs/by-name/zf/zfp/package.nix
@@ -1,11 +1,20 @@
-{ cmake, cudatoolkit, fetchFromGitHub, gfortran, lib, llvmPackages, python3Packages, stdenv
-, config
-, enableCfp ? true
-, enableCuda ? config.cudaSupport
-, enableFortran ? builtins.elem stdenv.hostPlatform.system gfortran.meta.platforms
-, enableOpenMP ? true
-, enablePython ? true
-, enableUtilities ? true }:
+{
+  cmake,
+  cudatoolkit,
+  fetchFromGitHub,
+  gfortran,
+  lib,
+  llvmPackages,
+  python3Packages,
+  stdenv,
+  config,
+  enableCfp ? true,
+  enableCuda ? config.cudaSupport,
+  enableFortran ? builtins.elem stdenv.hostPlatform.system gfortran.meta.platforms,
+  enableOpenMP ? true,
+  enablePython ? true,
+  enableUtilities ? true,
+}:
 
 stdenv.mkDerivation rec {
   pname = "zfp";
@@ -20,10 +29,18 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ cmake ];
 
-  buildInputs = lib.optional enableCuda cudatoolkit
+  buildInputs =
+    lib.optional enableCuda cudatoolkit
     ++ lib.optional enableFortran gfortran
     ++ lib.optional enableOpenMP llvmPackages.openmp
-    ++ lib.optionals enablePython (with python3Packages; [ cython numpy python ]);
+    ++ lib.optionals enablePython (
+      with python3Packages;
+      [
+        cython
+        numpy
+        python
+      ]
+    );
 
   # compile CUDA code for all extant GPUs so the binary will work with any GPU
   # and driver combination. to be ultimately solved upstream:
@@ -35,8 +52,10 @@ stdenv.mkDerivation rec {
     )
   '';
 
-  cmakeFlags = [
-  ] ++ lib.optional enableCfp "-DBUILD_CFP=ON"
+  cmakeFlags =
+    [
+    ]
+    ++ lib.optional enableCfp "-DBUILD_CFP=ON"
     ++ lib.optional enableCuda "-DZFP_WITH_CUDA=ON"
     ++ lib.optional enableFortran "-DBUILD_ZFORP=ON"
     ++ lib.optional enableOpenMP "-DZFP_WITH_OPENMP=ON"
