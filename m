From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/aporia: add nixos module
Date: Sat, 01 Jun 2024 07:26:33 +0000
Message-ID: <316347.patch.e07c5de11e8b@nixpkgs.nixlore.dev>
In-Reply-To: <316347@nixpkgs.nixlore.dev>
References: <316347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316347/commits/e07c5de11e8be4cd14d7770f4082663803fd0abf
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                 |   1 +
 .../services/display-managers/aporia.nix      | 115 ++++++++++++++++++
 .../services/display-managers/default.nix     |   2 +-
 nixos/modules/services/x11/xserver.nix        |   1 +
 4 files changed, 118 insertions(+), 1 deletion(-)
 create mode 100644 nixos/modules/services/display-managers/aporia.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index d062381889fb..dca824703b1c 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -579,6 +579,7 @@
   ./services/display-managers/greetd.nix
   ./services/display-managers/sddm.nix
   ./services/display-managers/ly.nix
+  ./services/display-managers/aporia.nix
   ./services/editors/emacs.nix
   ./services/editors/haste.nix
   ./services/editors/infinoted.nix
diff --git a/nixos/modules/services/display-managers/aporia.nix b/nixos/modules/services/display-managers/aporia.nix
new file mode 100644
index 000000000000..5e2f4ef99c62
--- /dev/null
+++ b/nixos/modules/services/display-managers/aporia.nix
@@ -0,0 +1,115 @@
+{ config, lib, pkgs, ... }:
+let
+  cfg = config.services.displayManager.aporia;
+in {
+  options = {
+    services.displayManager.aporia = {
+      enable = lib.mkEnableOption "aporia as the display manager";
+
+      package = lib.mkPackageOption pkgs [ "aporia" ] { };
+
+      settings = {
+        ascii = {
+          name = lib.mkOption {
+            description = "Ascii art filename";
+            type = lib.types.str;
+            default = "default";
+          };
+
+          text = lib.mkOption {
+            description = "filepath to the ascii art to display in background";
+            type = lib.types.nullOr lib.types.lines;
+            default = null;
+          };
+        };
+
+        box-width = lib.mkOption {
+          description = "size of the box in the top left";
+          type = lib.types.ints.positive;
+          default = 50;
+        };
+
+        commands = {
+          reboot = lib.mkOption {
+            description = "reboot commands to use";
+            type = lib.types.str;
+            default = "/run/current-system/systemd/bin/systemctl reboot";
+          };
+
+          shutdown = lib.mkOption {
+            description = "shutdown commands to use";
+            type = lib.types.str;
+            default = "/run/current-system/systemd/bin/systemctl poweroff";
+          };
+        };
+      };
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    security.pam.services.aporia = {
+      startSession = true;
+      unixAuth = true;
+    };
+
+    environment = lib.mkMerge [
+      (let
+       session-prefix = config.services.displayManager.sessionData.desktops;
+      in {
+        etc."aporia/config".text = (lib.optionalString (cfg.settings.ascii.text != null) ''
+        # Ascii is the name of the ascii file to use
+        ascii = ${cfg.settings.ascii.name}
+        '') + ''
+        # The size of the box in the top left.
+        # Warning: values lower than 35 will not display properly.
+        box_width = ${builtins.toString cfg.settings.box-width}
+
+        # The shutdown and reboot commands to use
+        shutdown_command = ${cfg.settings.commands.shutdown}
+        reboot_command = ${cfg.settings.commands.reboot}
+
+        # The paths to search for desktop files
+        xsessions_path = "${session-prefix}/share/xsessions
+        wayland_sessions_path = ${session-prefix}/share/wayland-sessions
+        '';
+
+        pathsToLink = [ "/share/aporia" ];
+        systemPackages = [ cfg.package ];
+      })
+      (lib.mkIf (cfg.settings.ascii.text != null) {
+        etc."aporia/${cfg.settings.ascii.name}.ascii".text = cfg.settings.ascii.text;
+      })
+    ];
+
+    services = {
+      dbus.packages = [ cfg.package ];
+
+      displayManager = {
+        enable = true;
+        execCmd = "exec /run/current-system/sw/bin/aporia";
+      };
+
+     xserver = lib.mkIf config.services.xserver.enable {
+        tty = null;
+        display = null;
+      };
+    };
+
+    systemd.services.display-manager = {
+      after = [
+        "systemd-user-sessions.service"
+        "plymouth-quit-wait.service"
+      ];
+
+      conflicts = [ "getty@tty1.service" ];
+
+      serviceConfig = {
+        Type = "idle";
+        StandardInput = "tty";
+        TTYPath = "/dev/tty1";
+        TTYReset = "yes";
+        TTYVHangup = "yes";
+      };
+    };
+  };
+}
diff --git a/nixos/modules/services/display-managers/default.nix b/nixos/modules/services/display-managers/default.nix
index 2bcef6106cc0..be5a2682fa02 100644
--- a/nixos/modules/services/display-managers/default.nix
+++ b/nixos/modules/services/display-managers/default.nix
@@ -257,7 +257,7 @@ in
         dmConf = config.services.xserver.displayManager;
         noDmUsed =
           !(
-            dmConf.gdm.enable || cfg.sddm.enable || dmConf.xpra.enable || dmConf.lightdm.enable || cfg.ly.enable
+            dmConf.gdm.enable || cfg.sddm.enable || dmConf.xpra.enable || dmConf.lightdm.enable || cfg.ly.enable || cfg.aporia.enable
           );
       in
       lib.mkIf noDmUsed (lib.mkDefault false);
diff --git a/nixos/modules/services/x11/xserver.nix b/nixos/modules/services/x11/xserver.nix
index e7c4d04c9d8b..433dd04bf032 100644
--- a/nixos/modules/services/x11/xserver.nix
+++ b/nixos/modules/services/x11/xserver.nix
@@ -647,6 +647,7 @@ in
       let dmConf = cfg.displayManager;
           default = !(dmConf.gdm.enable
                     || config.services.displayManager.sddm.enable
+                    || config.services.displayManager.aporia.enable
                     || dmConf.xpra.enable
                     || dmConf.sx.enable
                     || dmConf.startx.enable
