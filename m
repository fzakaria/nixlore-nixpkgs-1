From: "Shawn8901" <shawn8901@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] portfolio: fix crash at startup
Date: Sun, 18 Aug 2024 19:40:39 +0000
Message-ID: <335669.patch.718275f83c54@nixpkgs.nixlore.dev>
In-Reply-To: <335669@nixpkgs.nixlore.dev>
References: <335669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335669/commits/718275f83c549cf8e80333b92ef1964af8ee172b
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/portfolio/package.nix | 25 +++++++++++++------------
 1 file changed, 13 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/po/portfolio/package.nix b/pkgs/by-name/po/portfolio/package.nix
index 3f65974c9d3a..6142aa26813a 100644
--- a/pkgs/by-name/po/portfolio/package.nix
+++ b/pkgs/by-name/po/portfolio/package.nix
@@ -1,15 +1,15 @@
 {
-  lib,
-  stdenv,
   autoPatchelfHook,
   fetchurl,
+  glib,
   glib-networking,
-  glibc,
-  gcc-unwrapped,
   gtk3,
-  openjdk17,
+  lib,
   libsecret,
   makeDesktopItem,
+  openjdk17,
+  stdenvNoCC,
+  swt,
   webkitgtk,
   wrapGAppsHook3,
   gitUpdater,
@@ -25,11 +25,15 @@ let
   };
 
   runtimeLibs = lib.makeLibraryPath [
+    glib
+    glib-networking
     gtk3
+    libsecret
+    swt
     webkitgtk
   ];
 in
-stdenv.mkDerivation rec {
+stdenvNoCC.mkDerivation rec {
   pname = "PortfolioPerformance";
   version = "0.70.3";
 
@@ -43,12 +47,8 @@ stdenv.mkDerivation rec {
     wrapGAppsHook3
   ];
 
-  buildInputs = [
-    gcc-unwrapped
-    glib-networking
-    glibc
-    libsecret
-  ];
+  dontConfigure = true;
+  dontBuild = true;
 
   installPhase = ''
     mkdir -p $out/portfolio
@@ -56,6 +56,7 @@ stdenv.mkDerivation rec {
 
     makeWrapper $out/portfolio/PortfolioPerformance $out/bin/portfolio \
       --prefix LD_LIBRARY_PATH : "${runtimeLibs}" \
+      --prefix CLASSPATH : "${swt}/jars/swt.jar" \
       --prefix PATH : ${openjdk17}/bin
 
     # Create desktop item
