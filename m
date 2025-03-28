From: "Jonas Rembser" <jonas.rembser@cern.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] root: 6.34.04 -> 6.34.06
Date: Fri, 28 Mar 2025 11:12:00 +0000
Message-ID: <393976.patch.b8379838ecaf@nixpkgs.nixlore.dev>
In-Reply-To: <393976@nixpkgs.nixlore.dev>
References: <393976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393976/commits/b8379838ecafa982c28a8dba8b77914efd848be1
X-GitHub-Login: guitargeek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some patches could be avoided thanks to the following upstream patches:

  * https://github.com/root-project/root/pull/18086
  * https://github.com/root-project/root/pull/18050
---
 pkgs/by-name/ro/root/package.nix | 12 ++----------
 1 file changed, 2 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/ro/root/package.nix b/pkgs/by-name/ro/root/package.nix
index a7804f7bf050..dc3321ce0050 100644
--- a/pkgs/by-name/ro/root/package.nix
+++ b/pkgs/by-name/ro/root/package.nix
@@ -18,7 +18,6 @@
   gnugrep,
   gnused,
   gsl,
-  lapack,
   libGLU,
   libGL,
   libxcrypt,
@@ -29,7 +28,6 @@
   xorg,
   xz,
   man,
-  openblas,
   openssl,
   pcre,
   nlohmann_json,
@@ -53,7 +51,7 @@
 
 stdenv.mkDerivation rec {
   pname = "root";
-  version = "6.34.04";
+  version = "6.34.06";
 
   passthru = {
     tests = import ./tests { inherit callPackage; };
@@ -61,7 +59,7 @@ stdenv.mkDerivation rec {
 
   src = fetchurl {
     url = "https://root.cern.ch/download/root_v${version}.source.tar.gz";
-    hash = "sha256-4yDFNzqOh7sptygJVMqDVa2MQpXPSSNWBvDIsgCss3Q=";
+    hash = "sha256-p5nWMtrlux7Ifq5uvARqEiaMaEnyqIN5IcEY/FG2z/M=";
   };
 
   clad_src = fetchgit {
@@ -90,7 +88,6 @@ stdenv.mkDerivation rec {
       gl2ps
       glew
       gsl
-      lapack
       libjpeg
       libpng
       libtiff
@@ -98,7 +95,6 @@ stdenv.mkDerivation rec {
       libxml2
       llvm_18
       lz4
-      openblas
       openssl
       patchRcPathCsh
       patchRcPathFish
@@ -132,10 +128,6 @@ stdenv.mkDerivation rec {
       substituteInPlace cmake/modules/SearchInstalledSoftware.cmake \
         --replace-fail 'set(lcgpackages ' '#set(lcgpackages '
 
-      # Make sure that clad is finding the right llvm version
-      substituteInPlace interpreter/cling/tools/plugins/clad/CMakeLists.txt \
-        --replace-fail '-DLLVM_DIR=''${LLVM_BINARY_DIR}' '-DLLVM_DIR=''${LLVM_CMAKE_PATH}'
-
       substituteInPlace interpreter/llvm-project/clang/tools/driver/CMakeLists.txt \
         --replace-fail 'add_clang_symlink(''${link} clang)' ""
 
