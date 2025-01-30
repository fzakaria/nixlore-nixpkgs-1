From: "Martin Zacho" <hi@martinzacho.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] add clipmenu env vars
Date: Thu, 30 Jan 2025 22:13:26 +0000
Message-ID: <378136.patch.330c86e08507@nixpkgs.nixlore.dev>
In-Reply-To: <378136@nixpkgs.nixlore.dev>
References: <378136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378136/commits/330c86e08507b6692d00c70c42a72d3d8068391b
X-GitHub-Login: mzacho
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/clipmenu.nix | 72 +++++++++++++++++++++---
 1 file changed, 65 insertions(+), 7 deletions(-)

diff --git a/nixos/modules/services/misc/clipmenu.nix b/nixos/modules/services/misc/clipmenu.nix
index cf17a443ed97..8c6ebb82a0a6 100644
--- a/nixos/modules/services/misc/clipmenu.nix
+++ b/nixos/modules/services/misc/clipmenu.nix
@@ -13,16 +13,74 @@ in
     enable = lib.mkEnableOption "clipmenu, the clipboard management daemon";
 
     package = lib.mkPackageOption pkgs "clipmenu" { };
+
+    cm_debug = lib.mkOption {
+      type = lib.types.bool;
+      description = "turn on debugging output";
+      default = false;
+    };
+
+    cm_dir = lib.mkOption {
+      type = lib.types.nullOr lib.types.str;
+      description = "Specify the base directory to store the cache dir in";
+      default = null;
+    };
+
+    cm_max_clips = lib.mkOption {
+      type = lib.types.ints.unsigned;
+      description = "soft maximum number of clips to store, 0 for inf. At $CM_MAX_CLIPS + 10, the number of clips is reduced to $CM_MAX_CLIPS";
+      default = 1000;
+    };
+
+    cm_oneshot = lib.mkOption {
+      type = lib.types.bool;
+      description = "run once immediately, do not loop";
+      default = false;
+    };
+
+    cm_own_clipboard = lib.mkOption {
+      type = lib.types.bool;
+      description = "take ownership of the clipboard. Note: this may cause missed copies if some other application also handles the clipboard directly";
+      default = false;
+    };
+
+    cm_selections = lib.mkOption {
+      type = lib.types.str;
+      description = "list of the selections to manage";
+      default = [
+        "clipboard"
+        "primary"
+      ];
+    };
+
+    cm_ignore_window = lib.mkOption {
+      type = lib.types.nullOr lib.types.str;
+      description = "disable recording the clipboard in windows where the windowname matches the given regex (e.g. a password manager), do not ignore any windows if unset or empty";
+      default = null;
+    };
   };
 
   config = lib.mkIf cfg.enable {
-    systemd.user.services.clipmenu = {
-      enable = true;
-      description = "Clipboard management daemon";
-      wantedBy = [ "graphical-session.target" ];
-      after = [ "graphical-session.target" ];
-      serviceConfig.ExecStart = "${cfg.package}/bin/clipmenud";
-    };
+    systemd.user.services.clipmenu =
+      {
+        enable = true;
+        description = "Clipboard management daemon";
+        wantedBy = [ "graphical-session.target" ];
+        after = [ "graphical-session.target" ];
+        serviceConfig.ExecStart = "${cfg.package}/bin/clipmenud";
+
+        environment.CM_DEBUG = builtins.toString cfg.cm_debug;
+        environment.CM_MAX_CLIPS = builtins.toString cfg.cm_max_clips;
+        environment.CM_ONESHOT = builtins.toString cfg.cm_oneshot;
+        environment.CM_OWN_CLIPBOARD = builtins.toString cfg.cm_own_clipboard;
+        environment.CM_SELECTIONS = builtins.toString cfg.cm_selections;
+      }
+      // lib.optionalAttrs (cfg.cm_dir != null) {
+        environment.CM_DIR = cfg.cm_dir;
+      }
+      // lib.optionalAttrs (cfg.cm_ignore_window != null) {
+        environment.CM_DIR = cfg.cm_ignore_window;
+      };
 
     environment.systemPackages = [ cfg.package ];
   };
