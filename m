From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] nixos/xkb: extract from xserver
Date: Thu, 02 May 2024 09:05:19 +0000
Message-ID: <308475.patch.1c7d99ff4565@nixpkgs.nixlore.dev>
In-Reply-To: <308475@nixpkgs.nixlore.dev>
References: <308475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308475/commits/1c7d99ff4565acf53c08079e0ff6b3cff59366f7
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Despite being named X keyboard extension, it is also used under wayland.
---
 nixos/modules/config/xkb.nix           | 73 +++++++++++++++++++
 nixos/modules/module-list.nix          |  1 +
 nixos/modules/services/x11/xserver.nix | 99 ++++----------------------
 3 files changed, 88 insertions(+), 85 deletions(-)
 create mode 100644 nixos/modules/config/xkb.nix

diff --git a/nixos/modules/config/xkb.nix b/nixos/modules/config/xkb.nix
new file mode 100644
index 000000000000..f41269fc4d0e
--- /dev/null
+++ b/nixos/modules/config/xkb.nix
@@ -0,0 +1,73 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
+let
+  cfg = config.environment.xkb;
+in
+{
+  options.environment.xkb = {
+    enable = lib.mkEnableOption "XKB - X Keyboard Extension";
+
+    dir = lib.mkOption {
+      type = lib.types.path;
+      default = "${pkgs.xkeyboard_config}/etc/X11/xkb";
+      defaultText = lib.literalExpression ''"''${pkgs.xkeyboard_config}/etc/X11/xkb"'';
+      description = ''
+        Path used for -xkbdir xserver parameter.
+      '';
+    };
+
+    layout = lib.mkOption {
+      type = lib.types.str;
+      default = "us";
+      description = ''
+        X keyboard layout, or multiple keyboard layouts separated by commas.
+      '';
+    };
+
+    model = lib.mkOption {
+      type = lib.types.str;
+      default = "pc104";
+      example = "presario";
+      description = ''
+        X keyboard model.
+      '';
+    };
+
+    options = lib.mkOption {
+      type = lib.types.commas;
+      default = "terminate:ctrl_alt_bksp";
+      example = "grp:caps_toggle,grp_led:scroll";
+      description = ''
+        X keyboard options; layout switching goes here.
+      '';
+    };
+
+    variant = lib.mkOption {
+      type = lib.types.str;
+      default = "";
+      example = "colemak";
+      description = ''
+        X keyboard variant.
+      '';
+    };
+  };
+
+  config = {
+    system.checks = lib.singleton (pkgs.runCommand "xkb-validated" {
+      inherit (cfg) dir model layout variant options;
+      nativeBuildInputs = with pkgs.buildPackages; [ xkbvalidate ];
+      preferLocalBuild = true;
+    } ''
+      ${lib.optionalString (config.environment.sessionVariables ? XKB_CONFIG_ROOT)
+        "export XKB_CONFIG_ROOT=${config.environment.sessionVariables.XKB_CONFIG_ROOT}"
+      }
+      XKB_CONFIG_ROOT="$dir" xkbvalidate "$model" "$layout" "$variant" "$options"
+      touch "$out"
+    '');
+  };
+}
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 9b8c627d4e1d..db34d1fe2178 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -46,6 +46,7 @@
   ./config/xdg/portals/wlr.nix
   ./config/xdg/sounds.nix
   ./config/xdg/terminal-exec.nix
+  ./config/xkb.nix
   ./config/zram.nix
   ./hardware/acpilight.nix
   ./hardware/all-firmware.nix
diff --git a/nixos/modules/services/x11/xserver.nix b/nixos/modules/services/x11/xserver.nix
index 5cec0ee0f1d5..a1a5282ee1d7 100644
--- a/nixos/modules/services/x11/xserver.nix
+++ b/nixos/modules/services/x11/xserver.nix
@@ -173,31 +173,16 @@ in
         "Use services.xserver.fontPath instead of useXFS")
       (mkRemovedOptionModule [ "services" "xserver" "useGlamor" ]
         "Option services.xserver.useGlamor was removed because it is unnecessary. Drivers that uses Glamor will use it automatically.")
-      (lib.mkRenamedOptionModuleWith {
-        sinceRelease = 2311;
-        from = [ "services" "xserver" "layout" ];
-        to = [ "services" "xserver" "xkb" "layout" ];
-      })
-      (lib.mkRenamedOptionModuleWith {
-        sinceRelease = 2311;
-        from = [ "services" "xserver" "xkbModel" ];
-        to = [ "services" "xserver" "xkb" "model" ];
-      })
-      (lib.mkRenamedOptionModuleWith {
-        sinceRelease = 2311;
-        from = [ "services" "xserver" "xkbOptions" ];
-        to = [ "services" "xserver" "xkb" "options" ];
-      })
-      (lib.mkRenamedOptionModuleWith {
-        sinceRelease = 2311;
-        from = [ "services" "xserver" "xkbVariant" ];
-        to = [ "services" "xserver" "xkb" "variant" ];
-      })
-      (lib.mkRenamedOptionModuleWith {
-        sinceRelease = 2311;
-        from = [ "services" "xserver" "xkbDir" ];
-        to = [ "services" "xserver" "xkb" "dir" ];
-      })
+      (lib.mkRenamedOptionModule [ "services" "xserver" "layout" ] [ "environment" "xkb" "layout" ])
+      (lib.mkRenamedOptionModule [ "services" "xserver" "xkb" "layout" ] [ "environment" "xkb" "layout" ])
+      (lib.mkRenamedOptionModule [ "services" "xserver" "xkb" "dir" ] [ "environment" "xkb" "dir" ])
+      (lib.mkRenamedOptionModule [ "services" "xserver" "xkb" "model" ] [ "environment" "xkb" "model" ])
+      (lib.mkRenamedOptionModule [ "services" "xserver" "xkb" "options" ] [ "environment" "xkb" "options" ])
+      (lib.mkRenamedOptionModule [ "services" "xserver" "xkb" "variant" ] [ "environment" "xkb" "variant" ])
+      (lib.mkRenamedOptionModule [ "services" "xserver" "xkbDir" ] [ "environment" "xkb" "dir" ])
+      (lib.mkRenamedOptionModule [ "services" "xserver" "xkbModel" ] [ "environment" "xkb" "model" ])
+      (lib.mkRenamedOptionModule [ "services" "xserver" "xkbOptions" ] [ "environment" "xkb" "options" ])
+      (lib.mkRenamedOptionModule [ "services" "xserver" "xkbVariant" ] [ "environment" "xkb" "variant" ])
     ];
 
 
@@ -362,52 +347,6 @@ in
         '';
       };
 
-      xkb = {
-        layout = mkOption {
-          type = types.str;
-          default = "us";
-          description = ''
-            X keyboard layout, or multiple keyboard layouts separated by commas.
-          '';
-        };
-
-        model = mkOption {
-          type = types.str;
-          default = "pc104";
-          example = "presario";
-          description = ''
-            X keyboard model.
-          '';
-        };
-
-        options = mkOption {
-          type = types.commas;
-          default = "terminate:ctrl_alt_bksp";
-          example = "grp:caps_toggle,grp_led:scroll";
-          description = ''
-            X keyboard options; layout switching goes here.
-          '';
-        };
-
-        variant = mkOption {
-          type = types.str;
-          default = "";
-          example = "colemak";
-          description = ''
-            X keyboard variant.
-          '';
-        };
-
-        dir = mkOption {
-          type = types.path;
-          default = "${pkgs.xkeyboard_config}/etc/X11/xkb";
-          defaultText = literalExpression ''"''${pkgs.xkeyboard_config}/etc/X11/xkb"'';
-          description = ''
-            Path used for -xkbdir xserver parameter.
-          '';
-        };
-      };
-
       config = mkOption {
         type = types.lines;
         description = ''
@@ -639,6 +578,8 @@ in
   ###### implementation
 
   config = mkIf cfg.enable {
+    environment.xkb.enable = true;
+
     services.displayManager.enable = true;
 
     services.xserver.displayManager.lightdm.enable =
@@ -683,7 +624,7 @@ in
         {
           "X11/xorg.conf".source = "${configFile}";
           # -xkbdir command line option does not seems to be passed to xkbcomp.
-          "X11/xkb".source = "${cfg.xkb.dir}";
+          "X11/xkb".source = "${config.environment.xkb.dir}";
         })
       # Needed since 1.18; see https://bugs.freedesktop.org/show_bug.cgi?id=89023#c5
       // (let cfgPath = "X11/xorg.conf.d/10-evdev.conf"; in
@@ -739,7 +680,7 @@ in
 
     services.xserver.displayManager.xserverArgs =
       [ "-config ${configFile}"
-        "-xkbdir" "${cfg.xkb.dir}"
+        "-xkbdir" "${config.environment.xkb.dir}"
       ] ++ optional (cfg.display != null) ":${toString cfg.display}"
         ++ optional (cfg.tty     != null) "vt${toString cfg.tty}"
         ++ optional (cfg.dpi     != null) "-dpi ${toString cfg.dpi}"
@@ -756,18 +697,6 @@ in
         xorg.xf86inputevdev.out
       ];
 
-    system.checks = singleton (pkgs.runCommand "xkb-validated" {
-      inherit (cfg.xkb) dir model layout variant options;
-      nativeBuildInputs = with pkgs.buildPackages; [ xkbvalidate ];
-      preferLocalBuild = true;
-    } ''
-      ${optionalString (config.environment.sessionVariables ? XKB_CONFIG_ROOT)
-        "export XKB_CONFIG_ROOT=${config.environment.sessionVariables.XKB_CONFIG_ROOT}"
-      }
-      XKB_CONFIG_ROOT="$dir" xkbvalidate "$model" "$layout" "$variant" "$options"
-      touch "$out"
-    '');
-
     services.xserver.config =
       ''
         Section "ServerFlags"
