From: "Atemu" <atemu.main@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/28] mlterm: initial mini-module conversion
Date: Fri, 17 May 2024 12:01:08 +0000
Message-ID: <312432.patch.0d3005f5f939@nixpkgs.nixlore.dev>
In-Reply-To: <312432@nixpkgs.nixlore.dev>
References: <312432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312432/commits/0d3005f5f9392df72b541441488fa62034d637f1
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../terminal-emulators/mlterm/default.nix     | 39 ++++++++-----------
 .../terminal-emulators/mlterm/options.nix     | 38 ++++++++++++++++++
 2 files changed, 54 insertions(+), 23 deletions(-)
 create mode 100644 pkgs/applications/terminal-emulators/mlterm/options.nix

diff --git a/pkgs/applications/terminal-emulators/mlterm/default.nix b/pkgs/applications/terminal-emulators/mlterm/default.nix
index 28f027401bd7..4d3411950da2 100644
--- a/pkgs/applications/terminal-emulators/mlterm/default.nix
+++ b/pkgs/applications/terminal-emulators/mlterm/default.nix
@@ -20,17 +20,6 @@
 , gtk ? gtk3
 # List of gui libraries to use. According to `./configure --help` ran on
 # release 3.9.3, options are: (xlib|win32|fb|quartz|console|wayland|sdl2|beos)
-, enableGuis ? {
-  xlib = enableX11;
-  # From some reason, upstream's ./configure script disables compilation of the
-  # external tool `mlconfig` if `enableGuis.fb == true`. This behavior is not
-  # documentd in `./configure --help`, and it is reported here:
-  # https://github.com/arakiken/mlterm/issues/73
-  fb = false;
-  quartz = stdenv.isDarwin;
-  wayland = stdenv.isLinux;
-  sdl2 = true;
-}
 , libxkbcommon
 , wayland # for the "wayland" --with-gui option
 , SDL2 # for the "sdl" --with-gui option
@@ -74,17 +63,8 @@
   # Open Type layout support, (substituting glyphs with opentype fonts)
   otl = true;
 }
-# Configure the Exec directive in the generated .desktop file
-, desktopBinary ? (
-  if enableGuis.xlib then
-    "mlterm"
-  else if enableGuis.wayland then
-    "mlterm-wl"
-  else if enableGuis.sdl2 then
-    "mlterm-sdl2"
-  else
-    throw "mlterm: couldn't figure out what desktopBinary to use."
-  )
+
+, configuration ? { }
 }:
 
 let
@@ -96,6 +76,19 @@ let
   in
     lib.withFeatureAs (commaSepList != "") featureName commaSepList
   ;
+  eval = lib.evalModules {
+    modules = [
+      ./options.nix
+      configuration
+      {
+        _module.args = {
+          inherit stdenv;
+        };
+      }
+    ];
+  };
+  inherit (eval) config;
+  enableGuis = config.gui;
 in stdenv.mkDerivation (finalAttrs: {
   pname = "mlterm";
   version = "3.9.3";
@@ -193,7 +186,7 @@ in stdenv.mkDerivation (finalAttrs: {
 
   desktopItem = makeDesktopItem {
     name = "mlterm";
-    exec = "${desktopBinary} %U";
+    exec = "${config.desktopBinary} %U";
     icon = "mlterm";
     type = "Application";
     comment = "Multi Lingual TERMinal emulator";
diff --git a/pkgs/applications/terminal-emulators/mlterm/options.nix b/pkgs/applications/terminal-emulators/mlterm/options.nix
new file mode 100644
index 000000000000..8402640dd13c
--- /dev/null
+++ b/pkgs/applications/terminal-emulators/mlterm/options.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  config,
+  stdenv,
+  ...
+}:
+
+{
+  options = {
+    gui = {
+      xlib = lib.mkOption { default = config.x11; };
+      # From some reason, upstream's ./configure script disables compilation of the
+      # external tool `mlconfig` if `config.gui.fb == true`. This behavior is not
+      # documentd in `./configure --help`, and it is reported here:
+      # https://github.com/arakiken/mlterm/issues/73
+      fb = lib.mkOption { default = false; };
+      quartz = lib.mkOption { default = stdenv.isDarwin; };
+      wayland = lib.mkOption { default = stdenv.isLinux; };
+      sdl2 = lib.mkOption { default = true; };
+    };
+
+    # Whether to enable the X window system
+    x11 = lib.mkOption { default = stdenv.isLinux; };
+
+    desktopBinary = lib.mkOption {
+      default =
+        # Configure the Exec directive in the generated .desktop file
+        if config.gui.xlib then
+          "mlterm"
+        else if config.gui.wayland then
+          "mlterm-wl"
+        else if config.gui.sdl2 then
+          "mlterm-sdl2"
+        else
+          throw "mlterm: couldn't figure out what desktopBinary to use.";
+    };
+  };
+}
