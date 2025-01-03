From: "jan" <jan.lellmann@web.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/13] davinci-resolve: add control panels setup application
Date: Fri, 03 Jan 2025 20:54:48 +0000
Message-ID: <370719.patch.95929ba211dd@nixpkgs.nixlore.dev>
In-Reply-To: <370719@nixpkgs.nixlore.dev>
References: <370719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370719/commits/95929ba211dda5c122f4c5df70432e4c75c57a42
X-GitHub-Login: httpdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This adds the control panels setup dependencies, wrapper, and desktop
item.
---
 pkgs/by-name/da/davinci-resolve/package.nix | 28 +++++++++++++++++++--
 1 file changed, 26 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/da/davinci-resolve/package.nix b/pkgs/by-name/da/davinci-resolve/package.nix
index 5e081a15de03..00c466c1226e 100644
--- a/pkgs/by-name/da/davinci-resolve/package.nix
+++ b/pkgs/by-name/da/davinci-resolve/package.nix
@@ -195,22 +195,28 @@ fhs = buildFHSEnv {
       fontconfig
       freetype
       glib
+      krb5  # for DaVinci Control Panels Setup
       libGL
       libGLU
       libarchive
       libcap
+      libdrm
+      libpng12
       librsvg
       libtool
+      libusb1
       libuuid
-      libxcrypt # provides libcrypt.so.1
+      libxcrypt  # provides libcrypt.so.1
       libxkbcommon
       nspr
+      nss
       ocl-icd
       opencl-headers
       python3
       python3.pkgs.numpy
       udev
-      xdg-utils # xdg-open needed to open URLs
+      xcb-util-cursor
+      xdg-utils  # xdg-open needed to open URLs
       xorg.libICE
       xorg.libSM
       xorg.libX11
@@ -221,6 +227,7 @@ fhs = buildFHSEnv {
       xorg.libXfixes
       xorg.libXi
       xorg.libXinerama
+      xorg.libxkbfile
       xorg.libXrandr
       xorg.libXrender
       xorg.libXt
@@ -274,6 +281,7 @@ resolveUdev = runCommandLocal "davinci-resolve${lib.optionalString studioVariant
 resolveIcons = runCommandLocal "davinci-resolve${lib.optionalString studioVariant "-studio"}-icons" {} ''
   mkdir -p $out/share/icons/hicolor/128x128/apps
   ln -s ${davinci}/graphics/DV_Resolve.png $out/share/icons/hicolor/128x128/apps/davinci-resolve${lib.optionalString studioVariant "-studio"}.png
+  ln -s ${davinci}/graphics/DV_Panels.png $out/share/icons/hicolor/128x128/apps/davinci-resolve${lib.optionalString studioVariant "-studio"}-panels.png
 '';
 
 wrapper = ''${fhs}/bin/${davinci.pname}-fhs'';
@@ -288,6 +296,8 @@ resolveWrapper = mkWrapper "davinci-resolve${lib.optionalString studioVariant "-
 # in order to simplify running Resolve and related tools from the command line.
 resolveShellWrapper = mkWrapper "davinci-resolve${lib.optionalString studioVariant "-studio"}-shell" ["/usr/bin/env" "bash"];
 
+panelSetupWrapper = mkWrapper "davinci-resolve${lib.optionalString studioVariant "-studio"}-panels" ["${davinci}/DaVinci Control Panels Setup/DaVinci Control Panels Setup"];
+
 in
 symlinkJoin {
 
@@ -297,6 +307,7 @@ symlinkJoin {
   paths = [
     resolveWrapper
     resolveShellWrapper
+    panelSetupWrapper
 
     resolveUdev
     resolveIcons
@@ -319,6 +330,19 @@ symlinkJoin {
       ];
       startupWMClass = "resolve";
     })
+
+    (makeDesktopItem {
+      name = "davinci-resolve${lib.optionalString studioVariant "-studio"}-panels";
+      desktopName = "DaVinci Resolve${lib.optionalString studioVariant " Studio"} Control Panels Setup";
+      exec = "${panelSetupWrapper}/bin/davinci-resolve${lib.optionalString studioVariant "-studio"}-panels";
+      icon = "davinci-resolve${lib.optionalString studioVariant "-studio"}-panels";
+      categories = [
+        "AudioVideo"
+        "AudioVideoEditing"
+        "Video"
+        "Graphics"
+      ];
+    })
   ];
 
   passthru = {
