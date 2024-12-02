From: "Marco Rebhan" <me@dblsaiko.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] cplex: install desktop entry
Date: Mon, 02 Dec 2024 14:19:30 +0000
Message-ID: <361105.patch.e5e587880922@nixpkgs.nixlore.dev>
In-Reply-To: <361105@nixpkgs.nixlore.dev>
References: <361105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361105/commits/e5e587880922d00fa025d5b1d13f3fd55577ba9c
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/math/cplex/default.nix             | 18 ++++++++++++++++--
 1 file changed, 16 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/science/math/cplex/default.nix b/pkgs/applications/science/math/cplex/default.nix
index 27568cdb2144..01309b6db7c3 100644
--- a/pkgs/applications/science/math/cplex/default.nix
+++ b/pkgs/applications/science/math/cplex/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, makeWrapper, openjdk, gtk2, xorg, glibcLocales, releasePath ? null }:
+{ lib, stdenv, makeDesktopItem, copyDesktopItems, makeWrapper, openjdk, gtk2, xorg, glibcLocales, releasePath ? null }:
 
 # To use this package, you need to download your own cplex installer from IBM
 # and override the releasePath attribute to point to the location of the file.
@@ -26,7 +26,7 @@ stdenv.mkDerivation rec {
     else
       releasePath;
 
-  nativeBuildInputs = [ makeWrapper ];
+  nativeBuildInputs = [ copyDesktopItems makeWrapper ];
   buildInputs = [ openjdk gtk2 xorg.libXtst glibcLocales ];
 
   unpackPhase = "cp $src $name";
@@ -55,6 +55,9 @@ stdenv.mkDerivation rec {
       $out/cpoptimizer/bin/x86-64_linux/cpoptimizer\
       $out/bin
 
+    mkdir -p $out/share/pixmaps
+    ln -s $out/opl/oplide/icon.xpm $out/share/pixmaps/oplide.xpm
+
     mkdir -p $out/share/doc
     mv $out/doc $out/share/doc/$name
 
@@ -64,6 +67,17 @@ stdenv.mkDerivation rec {
     runHook postInstall
   '';
 
+  desktopItems = [
+    (makeDesktopItem {
+      name = "oplide";
+      desktopName = "IBM ILOG CPLEX Optimization Studio";
+      genericName = "Optimization Software";
+      icon = "oplide";
+      exec = "oplide";
+      categories = [ "Development" "IDE" "Math" "Science" ];
+    })
+  ];
+
   fixupPhase =
   let
     libraryPath = lib.makeLibraryPath [ stdenv.cc.cc gtk2 xorg.libXtst ];
