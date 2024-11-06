From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pixman: apply nixfmt
Date: Wed, 06 Nov 2024 06:59:52 +0000
Message-ID: <353959.patch.41655b61823f@nixpkgs.nixlore.dev>
In-Reply-To: <353959@nixpkgs.nixlore.dev>
References: <353959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353959/commits/41655b61823fd129a379e25335f4ff7eb1c4b220
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/pixman/package.nix | 56 +++++++++++++++++++-----------
 1 file changed, 35 insertions(+), 21 deletions(-)

diff --git a/pkgs/by-name/pi/pixman/package.nix b/pkgs/by-name/pi/pixman/package.nix
index 616b34d35ab1..a78fafad9275 100644
--- a/pkgs/by-name/pi/pixman/package.nix
+++ b/pkgs/by-name/pi/pixman/package.nix
@@ -1,25 +1,26 @@
-{ lib
-, stdenv
-, fetchurl
-, meson
-, ninja
-, pkg-config
-, libpng
-, glib /*just passthru*/
+{
+  lib,
+  stdenv,
+  fetchurl,
+  meson,
+  ninja,
+  pkg-config,
+  libpng,
+  glib, # just passthru
 
-# for passthru.tests
-, cairo
-, qemu
-, scribus
-, tigervnc
-, wlroots_0_17
-, wlroots_0_18
-, xwayland
+  # for passthru.tests
+  cairo,
+  qemu,
+  scribus,
+  tigervnc,
+  wlroots_0_17,
+  wlroots_0_18,
+  xwayland,
 
-, gitUpdater
-, testers
+  gitUpdater,
+  testers,
 
-, __flattenIncludeHackHook
+  __flattenIncludeHackHook,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -42,7 +43,12 @@ stdenv.mkDerivation (finalAttrs: {
 
   separateDebugInfo = !stdenv.hostPlatform.isStatic;
 
-  nativeBuildInputs = [ meson ninja pkg-config __flattenIncludeHackHook ];
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+    __flattenIncludeHackHook
+  ];
 
   buildInputs = [ libpng ];
 
@@ -62,7 +68,15 @@ stdenv.mkDerivation (finalAttrs: {
 
   passthru = {
     tests = {
-      inherit cairo qemu scribus tigervnc wlroots_0_17 wlroots_0_18 xwayland;
+      inherit
+        cairo
+        qemu
+        scribus
+        tigervnc
+        wlroots_0_17
+        wlroots_0_18
+        xwayland
+        ;
       pkg-config = testers.hasPkgConfigModules {
         package = finalAttrs.finalPackage;
       };
