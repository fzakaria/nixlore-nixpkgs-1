From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libblocksruntime: unstable-2014-06-24 -> unstable-2017-10-28 and modernize
Date: Sun, 06 Oct 2024 18:17:19 +0000
Message-ID: <346913.patch.bb0a8ccd8b1f@nixpkgs.nixlore.dev>
In-Reply-To: <346913@nixpkgs.nixlore.dev>
References: <346913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346913/commits/bb0a8ccd8b1fa126ea127ee2218c227be45fc51a
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build and install the shared library if not static
static library is built even with `-shared` specified but what is
installed can be specified during install.
---
 .../libraries/libblocksruntime/default.nix    | 37 ++++++++++++-------
 1 file changed, 24 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/libraries/libblocksruntime/default.nix b/pkgs/development/libraries/libblocksruntime/default.nix
index 0ab380064429..7485e230d677 100644
--- a/pkgs/development/libraries/libblocksruntime/default.nix
+++ b/pkgs/development/libraries/libblocksruntime/default.nix
@@ -1,31 +1,42 @@
-{ lib, stdenv, fetchFromGitHub, clang }:
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+}:
 
 stdenv.mkDerivation {
   pname = "blocksruntime";
-  version = "unstable-2014-06-24";
+  version = "unstable-2017-10-28";
 
   src = fetchFromGitHub {
     owner = "mackyle";
     repo = "blocksruntime";
-    rev = "b5c5274daf1e0e46ecc9ad8f6f69889bce0a0a5d";
-    sha256 = "0ic4lagagkylcvwgf10mg0s1i57h4i25ds2fzvms22xj4zwzk1sd";
+    rev = "9cc93ae2b58676c23fd02cf0c686fa15b7a3ff81";
+    sha256 = "sha256-pQMNZBgkF4uADOVCWXB5J3qQt8JMe8vo6ZmbtSVA5Xo=";
   };
 
-  buildInputs = [ clang ];
-
-  configurePhase = ''
-    export CC=clang
-    export CXX=clang++
+  buildPhase = ''
+    runHook preBuild
+    ./buildlib ${lib.optionalString (!stdenv.hostPlatform.isStatic) "-shared"}
+    runHook postBuild
   '';
 
-  buildPhase = "./buildlib";
+  installPhase = ''
+    runHook preInstall
+    prefix="/" DESTDIR=$out ./installlib ${
+      if stdenv.hostPlatform.isStatic then "-static" else "-shared"
+    }
+    runHook postInstall
+  '';
 
-  checkPhase = "./checktests";
+  checkPhase = ''
+    runHook preCheck
+    ./checktests
+    runHook postChck
+  '';
 
   doCheck = false; # hasdescriptor.c test fails, hrm.
 
-  installPhase = ''prefix="/" DESTDIR=$out ./installlib'';
-
   meta = with lib; {
     description = "Installs the BlocksRuntime library from the compiler-rt";
     homepage = "https://github.com/mackyle/blocksruntime";
