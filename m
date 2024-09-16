From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bochs: configure via module system
Date: Mon, 16 Sep 2024 02:00:32 +0000
Message-ID: <342188.patch.1842dc2d8015@nixpkgs.nixlore.dev>
In-Reply-To: <342188@nixpkgs.nixlore.dev>
References: <342188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342188/commits/1842dc2d8015223dde4792a4e9ccb70e8a218b26
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Inspired by Atemu
---
 pkgs/by-name/bo/bochs/options.nix | 40 +++++++++++++++++++++++++++++++
 pkgs/by-name/bo/bochs/package.nix | 26 ++++++++++++++++----
 2 files changed, 61 insertions(+), 5 deletions(-)
 create mode 100644 pkgs/by-name/bo/bochs/options.nix

diff --git a/pkgs/by-name/bo/bochs/options.nix b/pkgs/by-name/bo/bochs/options.nix
new file mode 100644
index 000000000000..e0bed56ebf0d
--- /dev/null
+++ b/pkgs/by-name/bo/bochs/options.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  config,
+  stdenv,
+  _pkgs,
+  ...
+}:
+
+{
+  options = {
+    SDL2 = lib.mkOption {
+      type = lib.types.bool;
+      default = lib.meta.availableOn stdenv.hostPlatform _pkgs.SDL2;
+      description = ''
+        Enable SDL2 interface.
+      '';
+    };
+    X11 = lib.mkOption {
+      type = lib.types.bool;
+      default = lib.meta.availableOn stdenv.hostPlatform _pkgs.libX11;
+      description = ''
+        Enable X11 interface.
+      '';
+    };
+    term = lib.mkOption {
+      type = lib.types.bool;
+      default = lib.meta.availableOn stdenv.hostPlatform _pkgs.ncurses;
+      description = ''
+        Enable ncurses terminal interface.
+      '';
+    };
+    wx = lib.mkOption {
+      type = lib.types.bool;
+      default = lib.meta.availableOn stdenv.hostPlatform _pkgs.wxGTK32;
+      description = ''
+        Enable wxWidgets interface.
+      '';
+    };
+  };
+}
diff --git a/pkgs/by-name/bo/bochs/package.nix b/pkgs/by-name/bo/bochs/package.nix
index 2bb8d36f3edb..5ddc30579937 100644
--- a/pkgs/by-name/bo/bochs/package.nix
+++ b/pkgs/by-name/bo/bochs/package.nix
@@ -18,13 +18,29 @@
   stdenv,
   wget,
   wxGTK32,
-  # Boolean flags
-  enableSDL2 ? true,
-  enableTerm ? true,
-  enableWx ? !stdenv.hostPlatform.isDarwin,
-  enableX11 ? !stdenv.hostPlatform.isDarwin,
+  _configuration ? {},
 }:
 
+let
+  eval = lib.evalModules {
+    modules = [
+      ./options.nix
+      _configuration
+      {
+        _module.args = {
+          inherit stdenv;
+          _pkgs = {
+            inherit SDL2 ncurses wxGTK32 libX11;
+          };
+        };
+      }
+    ];
+  };
+  enableSDL2 = eval.config.SDL2;
+  enableTerm = eval.config.term;
+  enableWx = eval.config.wx;
+  enableX11 = eval.config.X11;
+in
 stdenv.mkDerivation (finalAttrs: {
   pname = "bochs";
   version = "2.8";
