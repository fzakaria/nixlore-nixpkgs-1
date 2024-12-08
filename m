From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] galario: nixfmt
Date: Sun, 08 Dec 2024 03:48:24 +0000
Message-ID: <363044.patch.7946d711304e@nixpkgs.nixlore.dev>
In-Reply-To: <363044@nixpkgs.nixlore.dev>
References: <363044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363044/commits/7946d711304e82baa1077687ead8b63cdb51320f
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ga/galario/package.nix | 43 +++++++++++++++++++----------
 1 file changed, 28 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/ga/galario/package.nix b/pkgs/by-name/ga/galario/package.nix
index add2445f4462..56476ed562ea 100644
--- a/pkgs/by-name/ga/galario/package.nix
+++ b/pkgs/by-name/ga/galario/package.nix
@@ -1,12 +1,14 @@
-{ lib, stdenv
-, fetchzip
-, fetchFromGitHub
-, cmake
-, fftw
-, fftwFloat
-, enablePython ? false
-, pythonPackages ? null
-, llvmPackages
+{
+  lib,
+  stdenv,
+  fetchzip,
+  fetchFromGitHub,
+  cmake,
+  fftw,
+  fftwFloat,
+  enablePython ? false,
+  pythonPackages ? null,
+  llvmPackages,
 }:
 let
   # CMake recipes are needed to build galario
@@ -29,10 +31,13 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ cmake ];
 
-  buildInputs = [ fftw fftwFloat ]
-  ++ lib.optional enablePython pythonPackages.python
-  ++ lib.optional stdenv.hostPlatform.isDarwin llvmPackages.openmp
-  ;
+  buildInputs =
+    [
+      fftw
+      fftwFloat
+    ]
+    ++ lib.optional enablePython pythonPackages.python
+    ++ lib.optional stdenv.hostPlatform.isDarwin llvmPackages.openmp;
 
   propagatedBuildInputs = lib.optionals enablePython [
     pythonPackages.numpy
@@ -40,7 +45,10 @@ stdenv.mkDerivation rec {
     pythonPackages.pytest
   ];
 
-  nativeCheckInputs = lib.optionals enablePython [ pythonPackages.scipy pythonPackages.pytest-cov ];
+  nativeCheckInputs = lib.optionals enablePython [
+    pythonPackages.scipy
+    pythonPackages.pytest-cov
+  ];
 
   preConfigure = ''
     mkdir -p build/external/src
@@ -49,7 +57,12 @@ stdenv.mkDerivation rec {
   '';
 
   preCheck = ''
-    ${if stdenv.hostPlatform.isDarwin then "export DYLD_LIBRARY_PATH=$(pwd)/src/" else "export LD_LIBRARY_PATH=$(pwd)/src/"}
+    ${
+      if stdenv.hostPlatform.isDarwin then
+        "export DYLD_LIBRARY_PATH=$(pwd)/src/"
+      else
+        "export LD_LIBRARY_PATH=$(pwd)/src/"
+    }
     ${lib.optionalString enablePython "sed -i -e 's|^#!.*|#!${stdenv.shell}|' python/py.test.sh"}
   '';
 
