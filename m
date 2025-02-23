From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] colm: 0.13.0.7 -> 0.14.7-unstable-2023-03-13
Date: Sun, 23 Feb 2025 12:56:07 +0000
Message-ID: <384509.patch.f975d17bc3ea@nixpkgs.nixlore.dev>
In-Reply-To: <384509@nixpkgs.nixlore.dev>
References: <384509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384509/commits/f975d17bc3ea27f7368ff31413169da8c6c3b35e
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/colm/cross-compile.patch | 13 ----------
 pkgs/by-name/co/colm/package.nix         | 31 +++++++++++++++---------
 2 files changed, 20 insertions(+), 24 deletions(-)
 delete mode 100644 pkgs/by-name/co/colm/cross-compile.patch

diff --git a/pkgs/by-name/co/colm/cross-compile.patch b/pkgs/by-name/co/colm/cross-compile.patch
deleted file mode 100644
index 470ea23aaf1b..000000000000
--- a/pkgs/by-name/co/colm/cross-compile.patch
+++ /dev/null
@@ -1,13 +0,0 @@
---- a/configure.ac	2019-07-09 22:41:03.166948024 -0700
-+++ b/configure.ac	2019-07-09 22:41:16.699948056 -0700
-@@ -40,9 +40,7 @@
- 
- dnl Choose a default for the build_manual var. If the dist file is present in
- dnl the root then default to no, otherwise go for it.
--AC_CHECK_FILES( [$srcdir/DIST], 
--	[. $srcdir/DIST;], 
--	[build_manual=yes; ] )
-+build_manual=yes;
- 
- dnl Set to true if the manual should be built.
- AM_CONDITIONAL(BUILD_MANUAL, [test "x$build_manual" = "xyes"])
diff --git a/pkgs/by-name/co/colm/package.nix b/pkgs/by-name/co/colm/package.nix
index 19d8744aa1e2..8433821b3afa 100644
--- a/pkgs/by-name/co/colm/package.nix
+++ b/pkgs/by-name/co/colm/package.nix
@@ -1,28 +1,37 @@
 {
   lib,
   stdenv,
-  fetchurl,
+  fetchFromGitHub,
   makeWrapper,
   gcc,
   asciidoc,
+  python3Packages,
   autoreconfHook,
+  bash,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "colm";
-  version = "0.13.0.7";
+  version = "0.14.7-unstable-2023-03-13";
 
-  src = fetchurl {
-    url = "https://www.colm.net/files/colm/${pname}-${version}.tar.gz";
-    sha256 = "0f76iri173l2wja2v7qrwmf958cqwh5g9x4bhj2z8wknmlla6gz4";
+  src = fetchFromGitHub {
+    owner = "adrian-thurston";
+    repo = "colm";
+    rev = "28b6e0a01157049b4cb279b0ef25ea9dcf3b46ed";
+    hash = "sha256-Ype/KtbICGuueAvAErPc38HDxF1dmZ/bGjr+pc6bXLQ=";
   };
 
-  patches = [ ./cross-compile.patch ];
+  postPatch = ''
+    find . -type f -exec sed -i 's|^#!/bin/bash|#!${lib.getExe bash}|' {} \;
+  '';
+
+  configureFlags = [ "--enable-manual" ];
 
   nativeBuildInputs = [
     makeWrapper
     asciidoc
     autoreconfHook
+    python3Packages.pygments
   ];
 
   env = lib.optionalAttrs stdenv.cc.isGNU {
@@ -36,12 +45,12 @@ stdenv.mkDerivation rec {
       --prefix PATH ":" ${gcc}/bin
   '';
 
-  meta = with lib; {
+  meta = {
     description = "Programming language for the analysis and transformation of computer languages";
     mainProgram = "colm";
     homepage = "http://www.colm.net/open-source/colm";
-    license = licenses.gpl2;
-    platforms = platforms.unix;
-    maintainers = with maintainers; [ pSub ];
+    license = lib.licenses.gpl2;
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ pSub ];
   };
 }
