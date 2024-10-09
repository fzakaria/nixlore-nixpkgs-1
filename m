From: "nartsisss" <nartsiss+git@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] netbeans: 22 -> 23
Date: Wed, 09 Oct 2024 23:04:42 +0000
Message-ID: <347614.patch.6f115a07ce3f@nixpkgs.nixlore.dev>
In-Reply-To: <347614@nixpkgs.nixlore.dev>
References: <347614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347614/commits/6f115a07ce3ff2530dd1479310cdaae9a6edec79
X-GitHub-Login: nartsisss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/netbeans/package.nix | 46 ++++++++++++++++++++++------
 1 file changed, 36 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/ne/netbeans/package.nix b/pkgs/by-name/ne/netbeans/package.nix
index cfd9e0ae7d46..f0a54453bbff 100644
--- a/pkgs/by-name/ne/netbeans/package.nix
+++ b/pkgs/by-name/ne/netbeans/package.nix
@@ -1,9 +1,19 @@
-{ lib, stdenv, fetchurl, makeWrapper, makeDesktopItem, which, unzip, libicns, imagemagick
-, jdk17, perl
+{
+  lib,
+  stdenv,
+  fetchurl,
+  makeWrapper,
+  makeDesktopItem,
+  which,
+  unzip,
+  libicns,
+  imagemagick,
+  jdk21,
+  perl,
 }:
 
 let
-  version = "22";
+  version = "23";
   desktopItem = makeDesktopItem {
     name = "netbeans";
     exec = "netbeans";
@@ -19,7 +29,7 @@ stdenv.mkDerivation {
   inherit version;
   src = fetchurl {
     url = "mirror://apache/netbeans/netbeans/${version}/netbeans-${version}-bin.zip";
-    hash = "sha256-uuzC2iiTSn3czWod3aBbNh8mVM5bCvmjKUl0ptNdm3M=";
+    hash = "sha256-UNTW0K8JlkxOKz9oO3HUBPZ4yZY7uWBkFZd2uenXtZA=";
   };
 
   buildCommand = ''
@@ -34,9 +44,14 @@ stdenv.mkDerivation {
     mkdir -pv $out/bin
     cp -a netbeans $out
     makeWrapper $out/netbeans/bin/netbeans $out/bin/netbeans \
-      --prefix PATH : ${lib.makeBinPath [ jdk17 which ]} \
-      --prefix JAVA_HOME : ${jdk17.home} \
-      --add-flags "--jdkhome ${jdk17.home} \
+      --prefix PATH : ${
+        lib.makeBinPath [
+          jdk21
+          which
+        ]
+      } \
+      --prefix JAVA_HOME : ${jdk21.home} \
+      --add-flags "--jdkhome ${jdk21.home} \
       -J-Dawt.useSystemAAFontSettings=on -J-Dswing.aatext=true"
 
     # Extract pngs from the Apple icon image and create
@@ -57,8 +72,15 @@ stdenv.mkDerivation {
     ln -s ${desktopItem}/share/applications/* $out/share/applications
   '';
 
-  nativeBuildInputs = [ makeWrapper unzip ];
-  buildInputs = [ perl libicns imagemagick ];
+  nativeBuildInputs = [
+    makeWrapper
+    unzip
+  ];
+  buildInputs = [
+    perl
+    libicns
+    imagemagick
+  ];
 
   meta = {
     description = "Integrated development environment for Java, C, C++ and PHP";
@@ -68,7 +90,11 @@ stdenv.mkDerivation {
       binaryBytecode
       binaryNativeCode
     ];
-    maintainers = with lib.maintainers; [ sander rszibele kashw2 ];
+    maintainers = with lib.maintainers; [
+      sander
+      rszibele
+      kashw2
+    ];
     platforms = lib.platforms.unix;
     mainProgram = "netbeans";
   };
