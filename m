From: "Atemu" <atemu.main@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/28] mlterm: further conversion
Date: Fri, 17 May 2024 12:01:09 +0000
Message-ID: <312432.patch.77762e48fc05@nixpkgs.nixlore.dev>
In-Reply-To: <312432@nixpkgs.nixlore.dev>
References: <312432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312432/commits/77762e48fc053e95b912014fd1d8d2e51c7f6448
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../terminal-emulators/mlterm/default.nix            | 12 ++----------
 .../terminal-emulators/mlterm/options.nix            |  8 ++++++++
 2 files changed, 10 insertions(+), 10 deletions(-)

diff --git a/pkgs/applications/terminal-emulators/mlterm/default.nix b/pkgs/applications/terminal-emulators/mlterm/default.nix
index 4d3411950da2..f79dc57b1a00 100644
--- a/pkgs/applications/terminal-emulators/mlterm/default.nix
+++ b/pkgs/applications/terminal-emulators/mlterm/default.nix
@@ -23,13 +23,6 @@
 , libxkbcommon
 , wayland # for the "wayland" --with-gui option
 , SDL2 # for the "sdl" --with-gui option
-# List of typing engines, the default list enables compiling all of the
-# available ones, as recorded on release 3.9.3
-, enableTypeEngines ? {
-  xcore = false; # Considered legacy
-  xft = enableX11;
-  cairo = true;
-}
 , libX11
 , libXft
 , cairo
@@ -47,8 +40,6 @@
   registobmp = true;
   mlfc = true;
 }
-# Whether to enable the X window system
-, enableX11 ? stdenv.isLinux
 # Most of the input methods and other build features are enabled by default,
 # the following attribute set can be used to disable some of them. It's parsed
 # when we set `configureFlags`. If you find other configure Flags that require
@@ -89,6 +80,7 @@ let
   };
   inherit (eval) config;
   enableGuis = config.gui;
+  enableTypeEngines = config.typeEngines;
 in stdenv.mkDerivation (finalAttrs: {
   pname = "mlterm";
   version = "3.9.3";
@@ -166,7 +158,7 @@ in stdenv.mkDerivation (finalAttrs: {
     (withFeaturesList "type-engines" enableTypeEngines)
     (withFeaturesList "tools" enableTools)
     (withFeaturesList "gui" enableGuis)
-    (lib.withFeature enableX11 "x")
+    (lib.withFeature config.x11 "x")
   ] ++ lib.optionals (gtk != null) [
     "--with-gtk=${lib.versions.major gtk.version}.0"
   ] ++ (lib.mapAttrsToList (n: v: lib.enableFeature v n) enableFeatures) ++ [
diff --git a/pkgs/applications/terminal-emulators/mlterm/options.nix b/pkgs/applications/terminal-emulators/mlterm/options.nix
index 8402640dd13c..362aeed4af5f 100644
--- a/pkgs/applications/terminal-emulators/mlterm/options.nix
+++ b/pkgs/applications/terminal-emulators/mlterm/options.nix
@@ -22,6 +22,14 @@
     # Whether to enable the X window system
     x11 = lib.mkOption { default = stdenv.isLinux; };
 
+    typeEngines = {
+      # List of typing engines, the default list enables compiling all of the
+      # available ones, as recorded on release 3.9.3
+        xcore = lib.mkOption { default = false; }; # Considered legacy
+        xft = lib.mkOption { default = config.x11; };
+        cairo = lib.mkOption { default = true; };
+    };
+
     desktopBinary = lib.mkOption {
       default =
         # Configure the Exec directive in the generated .desktop file
