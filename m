From: "Mark Kohler" <mark.kohler@proteinsimple.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] saleae-logic-2: 2.4.12 -> 2.4.13
Date: Sun, 17 Dec 2023 05:03:13 +0000
Message-ID: <274888.patch.deefc5ad1e6d@nixpkgs.nixlore.dev>
In-Reply-To: <274888@nixpkgs.nixlore.dev>
References: <274888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274888/commits/deefc5ad1e6dbfa351fe34e0e644e2bbd835bc3e
X-GitHub-Login: mkohler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Fixes the crash on Linux when opening the software with a device
  already attached
- Fixes crash when changing IO voltage level on the original Logic 16
- Fixes the Linux 4GB memory limit

For full changelog, see https://ideas.saleae.com/f/changelog/2413/
---
 .../tools/misc/saleae-logic-2/default.nix     | 89 +++++++++----------
 1 file changed, 44 insertions(+), 45 deletions(-)

diff --git a/pkgs/development/tools/misc/saleae-logic-2/default.nix b/pkgs/development/tools/misc/saleae-logic-2/default.nix
index c15e7f6451be..f7b43ac14225 100644
--- a/pkgs/development/tools/misc/saleae-logic-2/default.nix
+++ b/pkgs/development/tools/misc/saleae-logic-2/default.nix
@@ -1,10 +1,11 @@
 { lib, fetchurl, makeDesktopItem, appimageTools }:
 let
   name = "saleae-logic-2";
-  version = "2.4.12";
+  version = "2.4.13";
   src = fetchurl {
-    url = "https://downloads.saleae.com/logic2/Logic-${version}-linux-x64.AppImage";
-    hash = "sha256-QqGtozLZtrS5UgnLmsKWxqbcTykLhlossVxuN4WNYzo=";
+    url =
+      "https://downloads.saleae.com/logic2/Logic-${version}-linux-x64.AppImage";
+    hash = "sha256-0GIZQKQDY3arDUlxjQKWOHDB3j76xVwkx5H+8q+d0Rc=";
   };
   desktopItem = makeDesktopItem {
     inherit name;
@@ -15,52 +16,50 @@ let
     genericName = "Logic analyzer";
     categories = [ "Development" ];
   };
-in
-appimageTools.wrapType2 {
+in appimageTools.wrapType2 {
   inherit name src;
 
   extraInstallCommands =
-    let
-      appimageContents = appimageTools.extractType2 { inherit name src; };
-    in
-      ''
-        mkdir -p $out/etc/udev/rules.d
-        cp ${appimageContents}/resources/linux-x64/99-SaleaeLogic.rules $out/etc/udev/rules.d/
-        mkdir -p $out/share/pixmaps
-        ln -s ${desktopItem}/share/applications $out/share/
-        cp ${appimageContents}/usr/share/icons/hicolor/256x256/apps/Logic.png $out/share/pixmaps/Logic.png
-      '';
+    let appimageContents = appimageTools.extractType2 { inherit name src; };
+    in ''
+      mkdir -p $out/etc/udev/rules.d
+      cp ${appimageContents}/resources/linux-x64/99-SaleaeLogic.rules $out/etc/udev/rules.d/
+      mkdir -p $out/share/pixmaps
+      ln -s ${desktopItem}/share/applications $out/share/
+      cp ${appimageContents}/usr/share/icons/hicolor/256x256/apps/Logic.png $out/share/pixmaps/Logic.png
+    '';
 
-  extraPkgs = pkgs: with pkgs; [
-    wget
-    unzip
-    glib
-    xorg.libX11
-    xorg.libxcb
-    xorg.libXcomposite
-    xorg.libXcursor
-    xorg.libXdamage
-    xorg.libXext
-    xorg.libXfixes
-    xorg.libXi
-    xorg.libXrender
-    xorg.libXtst
-    nss
-    nspr
-    dbus
-    gdk-pixbuf
-    gtk3
-    pango
-    atk
-    cairo
-    expat
-    xorg.libXrandr
-    xorg.libXScrnSaver
-    alsa-lib
-    at-spi2-core
-    cups
-    libxcrypt-legacy
-  ];
+  extraPkgs = pkgs:
+    with pkgs; [
+      wget
+      unzip
+      glib
+      xorg.libX11
+      xorg.libxcb
+      xorg.libXcomposite
+      xorg.libXcursor
+      xorg.libXdamage
+      xorg.libXext
+      xorg.libXfixes
+      xorg.libXi
+      xorg.libXrender
+      xorg.libXtst
+      nss
+      nspr
+      dbus
+      gdk-pixbuf
+      gtk3
+      pango
+      atk
+      cairo
+      expat
+      xorg.libXrandr
+      xorg.libXScrnSaver
+      alsa-lib
+      at-spi2-core
+      cups
+      libxcrypt-legacy
+    ];
 
   meta = with lib; {
     homepage = "https://www.saleae.com/";
