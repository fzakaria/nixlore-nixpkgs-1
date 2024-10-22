From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] scite: 5.2.2 -> 5.5.3
Date: Tue, 22 Oct 2024 11:23:21 +0000
Message-ID: <350462.patch.ee3099b5aaa9@nixpkgs.nixlore.dev>
In-Reply-To: <350462@nixpkgs.nixlore.dev>
References: <350462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350462/commits/ee3099b5aaa913b8701f59c0c64ff1e490b72f5e
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/scite/package.nix | 61 ++++++++++++++++++++-----------
 1 file changed, 39 insertions(+), 22 deletions(-)

diff --git a/pkgs/by-name/sc/scite/package.nix b/pkgs/by-name/sc/scite/package.nix
index 9c230a2984eb..e8b2c0ba9b50 100644
--- a/pkgs/by-name/sc/scite/package.nix
+++ b/pkgs/by-name/sc/scite/package.nix
@@ -1,17 +1,31 @@
-{ lib, stdenv, fetchurl, pkg-config, gtk2 }:
+{
+  lib,
+  stdenv,
+  fetchurl,
+  pkg-config,
+  wrapGAppsHook3,
+}:
 
-stdenv.mkDerivation {
+stdenv.mkDerivation (finalAttrs: {
   pname = "scite";
-  version = "5.2.2";
+  version = "5.5.3";
 
   src = fetchurl {
-    url = "https://www.scintilla.org/scite522.tgz";
-    sha256 = "1q46clclx8r0b8zbq2zi89sygszgqf9ra5l83r2fs0ghvjgh2cxd";
+    url = "https://www.scintilla.org/scite${lib.replaceStrings [ "." ] [ "" ] finalAttrs.version}.tgz";
+    hash = "sha256-MtXy8a4MzdJP8Rf6otc+Zu+KfYSJnmmXfBS8RVBBbOY=";
   };
 
-  nativeBuildInputs = [ pkg-config ];
-  buildInputs = [ gtk2 ];
-  sourceRoot = "scintilla/gtk";
+  nativeBuildInputs = [
+    pkg-config
+    wrapGAppsHook3
+  ];
+
+  sourceRoot = "scite/gtk";
+
+  makeFlags = [
+    "GTK3=1"
+    "prefix=${placeholder "out"}"
+  ];
 
   CXXFLAGS = [
     # GCC 13: error: 'intptr_t' does not name a type
@@ -19,24 +33,27 @@ stdenv.mkDerivation {
     "-include system_error"
   ];
 
-  buildPhase = ''
-    make
-    cd ../../lexilla/src
-    make
-    cd ../../scite/gtk
-    make prefix=$out/
-  '';
+  preBuild = ''
+    pushd ../../scintilla/gtk
+    make ''${makeFlags[@]}
+    popd
 
-  installPhase = ''
-    make install prefix=$out/
+    pushd ../../lexilla/src
+    make ''${makeFlags[@]}
+    popd
   '';
 
-  meta = with lib; {
+  enableParallelBuilding = true;
+
+  meta = {
     homepage = "https://www.scintilla.org/SciTE.html";
     description = "SCIntilla based Text Editor";
-    license = licenses.mit;
-    platforms = platforms.linux;
-    maintainers = [ maintainers.rszibele ];
+    license = lib.licenses.mit;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [
+      rszibele
+      aleksana
+    ];
     mainProgram = "SciTE";
   };
-}
+})
