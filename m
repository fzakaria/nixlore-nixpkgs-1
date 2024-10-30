From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] qt6.{qtwayland,qtbase}: Add `passthru.plugins`
Date: Wed, 30 Oct 2024 21:29:58 +0000
Message-ID: <352466.patch.58712c3f0d57@nixpkgs.nixlore.dev>
In-Reply-To: <352466@nixpkgs.nixlore.dev>
References: <352466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352466/commits/58712c3f0d575b910b3fa7fea7c63ce60beb31a0
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So we can propagate plugins in `wrapQtAppsHook` without
polluting the environment
---
 pkgs/development/libraries/qt-6/modules/qtbase.nix   | 12 ++++++++++--
 .../development/libraries/qt-6/modules/qtwayland.nix | 12 ++++++++++--
 2 files changed, 20 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/libraries/qt-6/modules/qtbase.nix b/pkgs/development/libraries/qt-6/modules/qtbase.nix
index 78365891d6fb..1750ff8206cd 100644
--- a/pkgs/development/libraries/qt-6/modules/qtbase.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtbase.nix
@@ -1,4 +1,5 @@
 { stdenv
+, runCommand
 , lib
 , src
 , patches ? [ ]
@@ -88,7 +89,7 @@
 let
   isCrossBuild = !stdenv.buildPlatform.canExecute stdenv.hostPlatform;
 in
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: rec {
   pname = "qtbase";
 
   inherit src version;
@@ -243,6 +244,13 @@ stdenv.mkDerivation rec {
 
   dontWrapQtApps = true;
 
+  passthru = {
+    plugins = runCommand "${finalAttrs.finalPackage.name}-only-plugins" { } ''
+      mkdir -p "$out/lib/qt-6/plugins"
+      ln -s "${finalAttrs.finalPackage}/lib/qt-6/plugins" "$out/lib/qt-6/plugins"
+    '';
+  };
+
   setupHook = ../hooks/qtbase-setup-hook.sh;
 
   meta = with lib; {
@@ -252,4 +260,4 @@ stdenv.mkDerivation rec {
     maintainers = with maintainers; [ milahu nickcao LunNova ];
     platforms = platforms.unix ++ platforms.windows;
   };
-}
+})
diff --git a/pkgs/development/libraries/qt-6/modules/qtwayland.nix b/pkgs/development/libraries/qt-6/modules/qtwayland.nix
index 54346345e4e3..eccb88dd49f7 100644
--- a/pkgs/development/libraries/qt-6/modules/qtwayland.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtwayland.nix
@@ -5,9 +5,10 @@
 , wayland-scanner
 , pkg-config
 , libdrm
+, runCommand
 }:
 
-qtModule {
+qtModule (finalAttrs: {
   pname = "qtwayland";
   # wayland-scanner needs to be propagated as both build
   # (for the wayland-scanner binary) and host (for the
@@ -22,4 +23,11 @@ qtModule {
   postPatch = ''
     cp ${wayland-scanner}/share/wayland/wayland.xml src/3rdparty/protocol/wayland/wayland.xml
   '';
-}
+
+  passthru = {
+    plugins = runCommand "${finalAttrs.finalPackage.name}-only-plugins" { } ''
+      mkdir -p "$out/lib/qt-6/plugins"
+      ln -s "${finalAttrs.finalPackage}/lib/qt-6/plugins" "$out/lib/qt-6/plugins"
+    '';
+  };
+})
