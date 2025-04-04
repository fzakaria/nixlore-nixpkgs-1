From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cromite: 134.0.6998.108 -> 135.0.7049.100
Date: Fri, 04 Apr 2025 18:16:03 +0000
Message-ID: <396081.patch.fd4c7d769afb@nixpkgs.nixlore.dev>
In-Reply-To: <396081@nixpkgs.nixlore.dev>
References: <396081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396081/commits/fd4c7d769afb154e962ad677ac140a705cdcd991
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cr/cromite/package.nix | 27 ++++++++++++---------------
 1 file changed, 12 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/cr/cromite/package.nix b/pkgs/by-name/cr/cromite/package.nix
index 1673ddaef1a2..118bee32b0a0 100644
--- a/pkgs/by-name/cr/cromite/package.nix
+++ b/pkgs/by-name/cr/cromite/package.nix
@@ -1,9 +1,9 @@
 {
-  fetchurl,
   lib,
+  stdenv,
+  fetchurl,
   makeBinaryWrapper,
   patchelf,
-  stdenv,
   copyDesktopItems,
   makeDesktopItem,
 
@@ -51,9 +51,6 @@
   # Command line programs
   coreutils,
 
-  # command line arguments which are always set e.g "--disable-gpu"
-  commandLineArgs ? "",
-
   # Will crash without.
   systemd,
 
@@ -96,6 +93,9 @@
 
   # For QT support
   qt6,
+
+  # command line arguments which are always set e.g "--disable-gpu"
+  commandLineArgs ? "",
 }:
 
 let
@@ -166,15 +166,15 @@ let
       qt6.qtbase
       qt6.qtwayland
     ];
-  commit = "ee9852e97e8e1d0ec5edf1c1b35fd1f8b57f2929";
+  commit = "0ffdb845a6a3308cbd9826bb78269d1d05cfb8aa";
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "cromite";
-  version = "134.0.6998.108";
+  version = "135.0.7049.100";
 
   src = fetchurl {
     url = "https://github.com/uazo/cromite/releases/download/v${finalAttrs.version}-${commit}/chrome-lin64.tar.gz";
-    hash = "sha256-P1dLdpFYQlnJYT2o02PietgL2VW0cTGqYLtbkBJyPl0=";
+    hash = "sha256-bB6CPqgwT1p7aXIKauOrRhG4dhCQ9tyO+HHRrkbrsPQ=";
   };
 
   # With strictDeps on, some shebangs were not being patched correctly
@@ -223,20 +223,17 @@ stdenv.mkDerivation (finalAttrs: {
     cp -v -a . $out/share/cromite
     # replace bundled vulkan-loader
     rm -v $out/share/cromite/libvulkan.so.1
-    ln -v -s -t "$out/share/cromite" "${lib.getLib vulkan-loader}/lib/libvulkan.so.1"
+    ln -v -s -t $out/share/cromite ${lib.getLib vulkan-loader}/lib/libvulkan.so.1
     # "--simulate-outdated-no-au" disables auto updates and browser outdated popup
     mkdir $out/bin
     makeWrapper $out/share/cromite/chrome $out/bin/cromite \
-      --prefix QT_PLUGIN_PATH  : "${qt6.qtbase}/lib/qt-6/plugins" \
-      --prefix QT_PLUGIN_PATH  : "${qt6.qtwayland}/lib/qt-6/plugins" \
+      --prefix QT_PLUGIN_PATH  : "${qt6.qtbase}/lib/qt-6/plugins:${qt6.qtwayland}/lib/qt-6/plugins" \
       --prefix NIXPKGS_QT6_QML_IMPORT_PATH : "${qt6.qtwayland}/lib/qt-6/qml" \
       --prefix LD_LIBRARY_PATH : "$rpath" \
-      --prefix PATH            : "$binpath" \
-      --suffix PATH            : "${lib.makeBinPath [ xdg-utils ]}" \
+      --prefix PATH            : "$binpath:${lib.makeBinPath [ xdg-utils ]}" \
       --prefix XDG_DATA_DIRS   : "$XDG_ICON_DIRS:$GSETTINGS_SCHEMAS_PATH:${addDriverRunpath.driverLink}/share" \
       --set CHROME_WRAPPER  "cromite" \
-      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}" \
-      --add-flags "--simulate-outdated-no-au='Tue, 31 Dec 2099 23:59:59 GMT'" \
+      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true --wayland-text-input-version=3}}" \
       --add-flags ${lib.escapeShellArg commandLineArgs}
 
     # Make sure that libGL and libvulkan are found by ANGLE libGLESv2.so
