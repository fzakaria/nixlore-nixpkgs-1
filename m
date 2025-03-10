From: "joyfulcat" <matyias13@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/12] fixed accidental paste typo
Date: Mon, 10 Mar 2025 13:07:46 +0000
Message-ID: <388679.patch.d5ad910543bc@nixpkgs.nixlore.dev>
In-Reply-To: <388679@nixpkgs.nixlore.dev>
References: <388679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388679/commits/d5ad910543bc6b400d5b4ce85bb181bf3fbaef5f
X-GitHub-Login: joyfulcat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/browsers/waterfox/default.nix  | 104 +++++++++---------
 1 file changed, 54 insertions(+), 50 deletions(-)

diff --git a/pkgs/applications/networking/browsers/waterfox/default.nix b/pkgs/applications/networking/browsers/waterfox/default.nix
index d34528e3615a..f2addda64c6c 100644
--- a/pkgs/applications/networking/browsers/waterfox/default.nix
+++ b/pkgs/applications/networking/browsers/waterfox/default.nix
@@ -1,59 +1,62 @@
-➜  ~ cat /media/mm/Ventoy/default.nix 
-{ lib
-, stdenv
-, fetchurl
-, wrapGAppsHook
-, alsa-lib
-, at-spi2-atk
-, at-spi2-core
-, atk
-, cairo
-, cups
-, dbus-glib
-, libnotify
-, libdrm
-, libxkbcommon
-, mesa
-, nspr
-, nss
-, pango
-, systemd
-, libpulseaudio
-, gdk-pixbuf
-, gtk3
-, makeDesktopItem
-, unzip
-, libX11
-, libXScrnSaver
-, libXcomposite
-, libXcursor
-, libXdamage
-, libXext
-, libXfixes
-, libXi
-, libXrandr
-, libXrender
-, libXtst
-, libxcb
-, writeText
-, patchelf
-, makeWrapper
-, libGL
-, ffmpeg
-, glib
-, pciutils  # Added for libpci.so
+{
+  lib,
+  stdenv,
+  fetchurl,
+  wrapGAppsHook,
+  alsa-lib,
+  at-spi2-atk,
+  at-spi2-core,
+  atk,
+  cairo,
+  cups,
+  dbus-glib,
+  libnotify,
+  libdrm,
+  libxkbcommon,
+  mesa,
+  nspr,
+  nss,
+  pango,
+  systemd,
+  libpulseaudio,
+  gdk-pixbuf,
+  gtk3,
+  makeDesktopItem,
+  unzip,
+  libX11,
+  libXScrnSaver,
+  libXcomposite,
+  libXcursor,
+  libXdamage,
+  libXext,
+  libXfixes,
+  libXi,
+  libXrandr,
+  libXrender,
+  libXtst,
+  libxcb,
+  writeText,
+  patchelf,
+  makeWrapper,
+  libGL,
+  ffmpeg,
+  glib,
+  pciutils, # Added for libpci.so
 }:
 
 let
   version = "6.5.4";
-  
+
   desktopItem = makeDesktopItem {
     name = "waterfox";
     exec = "waterfox %U";
     icon = "waterfox";
     desktopName = "Waterfox";
     genericName = "Web Browser";
-    categories = [ "Network" "WebBrowser" ];
+    categories = [
+      "Network"
+      "WebBrowser"
+    ];
     mimeTypes = [
       "text/html"
       "text/xml"
@@ -64,7 +67,7 @@ let
       "x-scheme-handler/ftp"
     ];
   };
-  
+
   prefsFile = writeText "waterfox-prefs.js" ''
     // Disable automatic updates and notifications
     pref("app.update.auto", false);
@@ -72,7 +75,8 @@ let
     pref("browser.crashReports.unsubmittedCheck.enabled", false);
   '';
 
-in stdenv.mkDerivation rec {
+in
+stdenv.mkDerivation rec {
   pname = "waterfox";
   inherit version;
 
@@ -123,7 +127,7 @@ in stdenv.mkDerivation rec {
     libGL
     ffmpeg
     glib
-    pciutils  # Added here
+    pciutils # Added here
   ];
 
   dontBuild = true;
@@ -188,7 +192,7 @@ in stdenv.mkDerivation rec {
     cp -L ${nspr}/lib/libnspr4.so $out/opt/waterfox/
     cp -L ${nspr}/lib/libplc4.so $out/opt/waterfox/
     cp -L ${nspr}/lib/libplds4.so $out/opt/waterfox/
-    
+
     # Copy NSS libraries if not already present
     for lib in ${nss}/lib/lib{nss3,nssutil3,smime3,ssl3}.so; do
       if [ ! -e $out/opt/waterfox/$(basename $lib) ]; then
