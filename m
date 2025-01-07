From: "Christoph Hollizeck" <christoph.hollizeck@hey.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pyfa: add desktop-item
Date: Tue, 07 Jan 2025 20:28:39 +0000
Message-ID: <371912.patch.59d9636bdf08@nixpkgs.nixlore.dev>
In-Reply-To: <371912@nixpkgs.nixlore.dev>
References: <371912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371912/commits/59d9636bdf0829af4becd4c7776fc153a5d3eded
X-GitHub-Login: Daholli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

put copydesktopItems in the right spot and add icon to required path

make sure copyDesktopItems actually runs
---
 pkgs/by-name/py/pyfa/package.nix | 20 ++++++++++++++++++++
 1 file changed, 20 insertions(+)

diff --git a/pkgs/by-name/py/pyfa/package.nix b/pkgs/by-name/py/pyfa/package.nix
index 2822e743b09f..16a5d2ace96d 100644
--- a/pkgs/by-name/py/pyfa/package.nix
+++ b/pkgs/by-name/py/pyfa/package.nix
@@ -6,6 +6,8 @@
   adwaita-icon-theme,
   wrapGAppsHook3,
   gdk-pixbuf,
+  makeDesktopItem,
+  copyDesktopItems,
 }:
 let
   version = "2.61.3";
@@ -22,6 +24,17 @@ python3Packages.buildPythonApplication rec {
     hash = "sha256-i8NcRTn817gqwQP6j0RPUJkq09eTI4nfe3EVqYnWRpo=";
   };
 
+  desktopItems = [
+    (makeDesktopItem {
+      name = pname;
+      exec = "${pname} %U";
+      icon = "pyfa";
+      desktopName = pname;
+      genericName = "Python fitting assistant for Eve Online";
+      categories = [ "Game" ];
+    })
+  ];
+
   build-system = [ python3Packages.setuptools ];
   dependencies = with python3Packages; [
     wxpython
@@ -50,6 +63,7 @@ python3Packages.buildPythonApplication rec {
   nativeBuildInputs = [
     python3Packages.pyinstaller
     wrapGAppsHook3
+    copyDesktopItems
   ];
 
   #
@@ -90,12 +104,18 @@ python3Packages.buildPythonApplication rec {
   # exposing the innards of pyfa to the rest of the env.
   #
   installPhase = ''
+    runHook preInstall
+
     mkdir -p $out/bin
     mkdir -p $out/share/pixmaps
+    mkdir -p $out/share/icons/hicolor/64x64/apps/
 
     cp -r dist/pyfa $out/share/
     cp imgs/gui/pyfa64.png $out/share/pixmaps/pyfa.png
+    cp imgs/gui/pyfa64.png $out/share/icons/hicolor/64x64/apps/${pname}.png
     ln -sf $out/share/pyfa/pyfa $out/bin/pyfa
+
+    runHook postInstall
   '';
 
   fixupPhase = ''
