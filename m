From: "Emery Hemingway" <emery@slow.janky.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cdesktopenv: 2.5.1 -> 2.5.2-23-gbb0a127a8
Date: Fri, 06 Jun 2025 16:40:59 +0000
Message-ID: <414552.patch.90cfe7f5fd33@nixpkgs.nixlore.dev>
In-Reply-To: <414552@nixpkgs.nixlore.dev>
References: <414552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414552/commits/90cfe7f5fd33245b9bb29112c6be9c6c9b09aa5c
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use a version from git until the next release builds with GCC-14
and the current libXau.

Ref #388196
---
 pkgs/by-name/cd/cdesktopenv/package.nix | 36 +++++++++++++++----------
 1 file changed, 22 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/cd/cdesktopenv/package.nix b/pkgs/by-name/cd/cdesktopenv/package.nix
index 55f2ad40ac74..1fbbee1ea2a3 100644
--- a/pkgs/by-name/cd/cdesktopenv/package.nix
+++ b/pkgs/by-name/cd/cdesktopenv/package.nix
@@ -1,10 +1,10 @@
 {
   lib,
   stdenv,
-  fetchurl,
+  fetchgit,
   libX11,
   bison,
-  ksh,
+  mksh,
   perl,
   libXinerama,
   libXt,
@@ -33,17 +33,23 @@
   flex,
   libXpm,
   rpcsvc-proto,
+  sessreg,
+  pkg-config,
+  lmdb,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "cde";
-  version = "2.5.1";
+  version = "2.5.2-23-gbb0a127a8";
 
-  src = fetchurl {
-    url = "mirror://sourceforge/cdesktopenv/cde-${version}.tar.gz";
-    hash = "sha256-caslezz2kbljwApv5igDPH345PK2YqQUTi1YZgvM1Dw=";
+  src = fetchgit {
+    url = "https://git.code.sf.net/p/cdesktopenv/code";
+    rev = "bb0a127a847f21de400bef038ff6a9c2153096c4";
+    hash = "sha256-57m7m5fvkstSnuNnEU2Y51uwgyvbTZ4IV6c4kj51PA4=";
   };
 
+  sourceRoot = "${finalAttrs.src.name}/cde";
+
   postPatch = ''
     for f in $(find . -type f ! -path doc/common); do
       sed -i \
@@ -62,7 +68,7 @@ stdenv.mkDerivation rec {
     done
 
     substituteInPlace configure.ac \
-      --replace "-I/usr/include/tirpc" "-I${libtirpc.dev}/include/tirpc"
+      --replace-warn "-I/usr/include/tirpc" "-I${libtirpc.dev}/include/tirpc"
 
     patchShebangs autogen.sh config.rpath contrib programs
   '';
@@ -82,9 +88,11 @@ stdenv.mkDerivation rec {
     libXScrnSaver
     tcl
     libXaw
-    ksh
+    mksh
     libxcrypt
     libXpm
+    sessreg
+    lmdb
   ];
   nativeBuildInputs = [
     bison
@@ -100,6 +108,7 @@ stdenv.mkDerivation rec {
     perl
     flex
     rpcsvc-proto
+    pkg-config
   ];
 
   enableParallelBuilding = true;
@@ -116,11 +125,10 @@ stdenv.mkDerivation rec {
     mkdir -p $out/opt/dt/bin
   '';
 
-  meta = with lib; {
+  meta = {
     description = "Common Desktop Environment";
     homepage = "https://sourceforge.net/projects/cdesktopenv/";
-    license = licenses.lgpl2;
-    maintainers = [ ];
-    platforms = platforms.linux;
+    license = lib.licenses.lgpl2;
+    platforms = lib.platforms.linux;
   };
-}
+})
