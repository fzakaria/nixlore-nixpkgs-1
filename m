From: "Atemu" <atemu.main@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/28] mlterm: finish conversion using helper function
Date: Fri, 17 May 2024 12:01:10 +0000
Message-ID: <312432.patch.33ac36670b29@nixpkgs.nixlore.dev>
In-Reply-To: <312432@nixpkgs.nixlore.dev>
References: <312432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312432/commits/33ac36670b295413a0d607c17d4a8231d8481556
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../terminal-emulators/mlterm/default.nix     | 32 ++-------------
 .../terminal-emulators/mlterm/options.nix     | 41 +++++++++++++++++--
 2 files changed, 41 insertions(+), 32 deletions(-)

diff --git a/pkgs/applications/terminal-emulators/mlterm/default.nix b/pkgs/applications/terminal-emulators/mlterm/default.nix
index f79dc57b1a00..7961437dcdca 100644
--- a/pkgs/applications/terminal-emulators/mlterm/default.nix
+++ b/pkgs/applications/terminal-emulators/mlterm/default.nix
@@ -26,35 +26,6 @@
 , libX11
 , libXft
 , cairo
-# List of external tools to create, this default list includes all default
-# tools, as recorded on release 3.9.3.
-, enableTools ? {
-  mlclient = true;
-  mlconfig = true;
-  mlcc = true;
-  mlterm-menu = true;
-  # Note that according to upstream's ./configure script, to disable
-  # mlimgloader you have to disable _all_ tools. See:
-  # https://github.com/arakiken/mlterm/issues/69
-  mlimgloader = true;
-  registobmp = true;
-  mlfc = true;
-}
-# Most of the input methods and other build features are enabled by default,
-# the following attribute set can be used to disable some of them. It's parsed
-# when we set `configureFlags`. If you find other configure Flags that require
-# dependencies, it'd be nice to make that contribution here.
-, enableFeatures ? {
-  uim = !stdenv.isDarwin;
-  ibus = !stdenv.isDarwin;
-  fcitx = !stdenv.isDarwin;
-  m17n = !stdenv.isDarwin;
-  ssh2 = true;
-  bidi = true;
-  # Open Type layout support, (substituting glyphs with opentype fonts)
-  otl = true;
-}
-
 , configuration ? { }
 }:
 
@@ -79,8 +50,11 @@ let
     ];
   };
   inherit (eval) config;
+  # For compat in order to not need to touch the entire drv
   enableGuis = config.gui;
   enableTypeEngines = config.typeEngines;
+  enableTools = config.tools;
+  enableFeatures = config.features;
 in stdenv.mkDerivation (finalAttrs: {
   pname = "mlterm";
   version = "3.9.3";
diff --git a/pkgs/applications/terminal-emulators/mlterm/options.nix b/pkgs/applications/terminal-emulators/mlterm/options.nix
index 362aeed4af5f..ff6e3af12ba0 100644
--- a/pkgs/applications/terminal-emulators/mlterm/options.nix
+++ b/pkgs/applications/terminal-emulators/mlterm/options.nix
@@ -5,6 +5,11 @@
   ...
 }:
 
+let
+  # For prototyping. In reality you may want to declare options manually
+  quickConvert = lib.mapAttrs (n: v: lib.mkOption { default = v; });
+in
+
 {
   options = {
     gui = {
@@ -25,9 +30,39 @@
     typeEngines = {
       # List of typing engines, the default list enables compiling all of the
       # available ones, as recorded on release 3.9.3
-        xcore = lib.mkOption { default = false; }; # Considered legacy
-        xft = lib.mkOption { default = config.x11; };
-        cairo = lib.mkOption { default = true; };
+      xcore = lib.mkOption { default = false; }; # Considered legacy
+      xft = lib.mkOption { default = config.x11; };
+      cairo = lib.mkOption { default = true; };
+    };
+
+    # Most of the input methods and other build features are enabled by default,
+    # the following attribute set can be used to disable some of them. It's parsed
+    # when we set `configureFlags`. If you find other configure Flags that require
+    # dependencies, it'd be nice to make that contribution here.
+    features = quickConvert {
+      uim = !stdenv.isDarwin;
+      ibus = !stdenv.isDarwin;
+      fcitx = !stdenv.isDarwin;
+      m17n = !stdenv.isDarwin;
+      ssh2 = true;
+      bidi = true;
+      # Open Type layout support, (substituting glyphs with opentype fonts)
+      otl = true;
+    };
+
+    # List of external tools to create, this default list includes all default
+    # tools, as recorded on release 3.9.3.
+    tools = quickConvert {
+      mlclient = true;
+      mlconfig = true;
+      mlcc = true;
+      mlterm-menu = true;
+      # Note that according to upstream's ./configure script, to disable
+      # mlimgloader you have to disable _all_ tools. See:
+      # https://github.com/arakiken/mlterm/issues/69
+      mlimgloader = true;
+      registobmp = true;
+      mlfc = true;
     };
 
     desktopBinary = lib.mkOption {
