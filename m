From: =?utf-8?q?Felix_Schr=C3=B6ter?= <dev@felschr.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] filebot: reformat with nixfmt-rfc-style
Date: Fri, 23 Aug 2024 21:11:07 +0000
Message-ID: <336870.patch.593550623025@nixpkgs.nixlore.dev>
In-Reply-To: <336870@nixpkgs.nixlore.dev>
References: <336870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336870/commits/59355062302530b787b3af49595052af00c7ab18
X-GitHub-Login: felschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/filebot/package.nix | 41 ++++++++++++++++++++++++-----
 1 file changed, 34 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/fi/filebot/package.nix b/pkgs/by-name/fi/filebot/package.nix
index 3fb98c8d7189..70062719eaf9 100644
--- a/pkgs/by-name/fi/filebot/package.nix
+++ b/pkgs/by-name/fi/filebot/package.nix
@@ -1,6 +1,19 @@
-{ lib, stdenv, fetchurl, coreutils, openjdk17, makeWrapper, autoPatchelfHook
-, zlib, libzen, libmediainfo, curlWithGnuTls, libmms, glib
-, genericUpdater, writeShellScript
+{
+  lib,
+  stdenv,
+  fetchurl,
+  coreutils,
+  openjdk17,
+  makeWrapper,
+  autoPatchelfHook,
+  zlib,
+  libzen,
+  libmediainfo,
+  curlWithGnuTls,
+  libmms,
+  glib,
+  genericUpdater,
+  writeShellScript,
 }:
 
 let
@@ -8,7 +21,8 @@ let
     url = "https://search.maven.org/remotecontent?filepath=com/googlecode/lanterna/lanterna/3.1.1/lanterna-3.1.1.jar";
     hash = "sha256-7zxCeXYW5v9ritnvkwRpPKdgSptCmkT3HJOaNgQHUmQ=";
   };
-in stdenv.mkDerivation (finalAttrs: {
+in
+stdenv.mkDerivation (finalAttrs: {
   pname = "filebot";
   version = "5.1.4";
 
@@ -19,9 +33,19 @@ in stdenv.mkDerivation (finalAttrs: {
 
   unpackPhase = "tar xvf $src";
 
-  nativeBuildInputs = [ makeWrapper autoPatchelfHook ];
+  nativeBuildInputs = [
+    makeWrapper
+    autoPatchelfHook
+  ];
 
-  buildInputs = [ zlib libzen libmediainfo curlWithGnuTls libmms glib ];
+  buildInputs = [
+    zlib
+    libzen
+    libmediainfo
+    curlWithGnuTls
+    libmms
+    glib
+  ];
 
   postPatch = ''
     # replace lanterna.jar to be able to specify `com.googlecode.lanterna.terminal.UnixTerminal.sttyCommand`
@@ -65,7 +89,10 @@ in stdenv.mkDerivation (finalAttrs: {
       binaryNativeCode
     ];
     license = licenses.unfreeRedistributable;
-    maintainers = with maintainers; [ gleber felschr ];
+    maintainers = with maintainers; [
+      gleber
+      felschr
+    ];
     platforms = platforms.linux;
     mainProgram = "filebot";
   };
