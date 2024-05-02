From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] nixos/xkb.extraLayout: merge into xkb module
Date: Thu, 02 May 2024 09:05:23 +0000
Message-ID: <308475.patch.8325c515a5b3@nixpkgs.nixlore.dev>
In-Reply-To: <308475@nixpkgs.nixlore.dev>
References: <308475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308475/commits/8325c515a5b334eed3a52690028c5db15237fc0a
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

services.xserver.exportConfiguration can be omitted, as sx and startx
set this themselves already and that is the correct location for that
setting anyway.

environment.sessionVariables.XKB_CONFIG_ROOT is now always set to make
things more consistent.
---
 nixos/modules/config/xkb.nix           | 105 ++++++++++++++++++++++++-
 nixos/modules/module-list.nix          |   1 -
 nixos/modules/services/x11/xserver.nix |   1 +
 pkgs/servers/x11/xorg/overrides.nix    |   2 +-
 4 files changed, 106 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/config/xkb.nix b/nixos/modules/config/xkb.nix
index bcd99f180720..857f2a16876f 100644
--- a/nixos/modules/config/xkb.nix
+++ b/nixos/modules/config/xkb.nix
@@ -7,6 +7,81 @@
 
 let
   cfg = config.environment.xkb;
+
+  layoutOpts = {
+    options = {
+      description = lib.mkOption {
+        type = lib.types.str;
+        description = "A short description of the layout.";
+      };
+
+      languages = lib.mkOption {
+        type = lib.types.listOf lib.types.str;
+        description = ''
+          A list of languages provided by the layout.
+          (Use ISO 639-2 codes, for example: "eng" for english)
+        '';
+      };
+
+      compatFile = lib.mkOption {
+        type = lib.types.nullOr lib.types.path;
+        default = null;
+        description = ''
+          The path to the xkb compat file.
+          This file sets the compatibility state, used to preserve
+          compatibility with xkb-unaware programs.
+          It must contain a `xkb_compat "name" { ... }` block.
+        '';
+      };
+
+      geometryFile = lib.mkOption {
+        type = lib.types.nullOr lib.types.path;
+        default = null;
+        description = ''
+          The path to the xkb geometry file.
+          This (completely optional) file describes the physical layout of
+          keyboard, which maybe be used by programs to depict it.
+          It must contain a `xkb_geometry "name" { ... }` block.
+        '';
+      };
+
+      keycodesFile = lib.mkOption {
+        type = lib.types.nullOr lib.types.path;
+        default = null;
+        description = ''
+          The path to the xkb keycodes file.
+          This file specifies the range and the interpretation of the raw
+          keycodes sent by the keyboard.
+          It must contain a `xkb_keycodes "name" { ... }` block.
+        '';
+      };
+
+      symbolsFile = lib.mkOption {
+        type = lib.types.nullOr lib.types.path;
+        default = null;
+        description = ''
+          The path to the xkb symbols file.
+          This is the most important file: it defines which symbol or action
+          maps to each key and must contain a
+          `xkb_symbols "name" { ... }` block.
+        '';
+      };
+
+      typesFile = lib.mkOption {
+        type = lib.types.nullOr lib.types.path;
+        default = null;
+        description = ''
+          The path to the xkb types file.
+          This file specifies the key types that can be associated with
+          the various keyboard keys.
+          It must contain a `xkb_types "name" { ... }` block.
+        '';
+      };
+
+    };
+  };
+
+  xkb_patched = pkgs.xorg.xkeyboardconfig_custom { layouts = cfg.extraLayouts; };
 in
 {
   options.environment.xkb = {
@@ -29,6 +104,27 @@ in
       '';
     };
 
+    extraLayouts = lib.mkOption {
+      type = lib.types.attrsOf (lib.types.submodule layoutOpts);
+      default = { };
+      example = lib.literalExpression ''
+        {
+           mine = {
+            description = "My custom xkb layout.";
+            languages = [ "eng" ];
+            symbolsFile = /path/to/my/layout;
+          };
+        }
+      '';
+      description = ''
+        Extra custom layouts that will be included in the xkb configuration.
+        Information on how to create a new layout can be found here:
+        <https://www.x.org/releases/current/doc/xorg-docs/input/XKB-Enhancing.html#Defining_New_Layouts>.
+        For more examples see
+        <https://wiki.archlinux.org/index.php/X_KeyBoard_extension#Basic_examples>
+      '';
+    };
+
     model = lib.mkOption {
       type = lib.types.str;
       default = "pc104";
@@ -58,7 +154,14 @@ in
   };
 
   config = lib.mkIf cfg.enable {
-    environment.etc."X11/xkb".source = cfg.dir;
+    environment = {
+      etc."X11/xkb".source = cfg.dir;
+      # runtime override supported by multiple libraries e. g. libxkbcommon
+      # https://xkbcommon.org/doc/current/group__include-path.html
+      sessionVariables.XKB_CONFIG_ROOT = cfg.dir;
+
+      xkb.dir = lib.mkIf (cfg.extraLayouts != { }) "${xkb_patched}/etc/X11/xkb";
+    };
 
     system.checks = lib.singleton (
       pkgs.runCommand "xkb-validated"
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index db34d1fe2178..0bf358de05aa 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1544,7 +1544,6 @@
   ./services/x11/display-managers/startx.nix
   ./services/x11/display-managers/sx.nix
   ./services/x11/display-managers/xpra.nix
-  ./services/x11/extra-layouts.nix
   ./services/x11/fractalart.nix
   ./services/x11/hardware/cmt.nix
   ./services/x11/hardware/digimend.nix
diff --git a/nixos/modules/services/x11/xserver.nix b/nixos/modules/services/x11/xserver.nix
index a1a5282ee1d7..8b3bf9c0fb85 100644
--- a/nixos/modules/services/x11/xserver.nix
+++ b/nixos/modules/services/x11/xserver.nix
@@ -174,6 +174,7 @@ in
       (mkRemovedOptionModule [ "services" "xserver" "useGlamor" ]
         "Option services.xserver.useGlamor was removed because it is unnecessary. Drivers that uses Glamor will use it automatically.")
       (lib.mkRenamedOptionModule [ "services" "xserver" "layout" ] [ "environment" "xkb" "layout" ])
+      (lib.mkRenamedOptionModule [ "services" "xserver" "xkb" "extraLayouts" ] [ "environment" "xkb" "extraLayouts" ])
       (lib.mkRenamedOptionModule [ "services" "xserver" "xkb" "layout" ] [ "environment" "xkb" "layout" ])
       (lib.mkRenamedOptionModule [ "services" "xserver" "xkb" "dir" ] [ "environment" "xkb" "dir" ])
       (lib.mkRenamedOptionModule [ "services" "xserver" "xkb" "model" ] [ "environment" "xkb" "model" ])
diff --git a/pkgs/servers/x11/xorg/overrides.nix b/pkgs/servers/x11/xorg/overrides.nix
index b3eb0e74dc68..e2d75c663eb2 100644
--- a/pkgs/servers/x11/xorg/overrides.nix
+++ b/pkgs/servers/x11/xorg/overrides.nix
@@ -664,7 +664,7 @@ self: super:
   });
 
   # xkeyboardconfig variant extensible with custom layouts.
-  # See nixos/modules/services/x11/extra-layouts.nix
+  # See nixos/modules/config/xkb.nix
   xkeyboardconfig_custom = { layouts ? { } }:
   let
     patchIn = name: layout:
