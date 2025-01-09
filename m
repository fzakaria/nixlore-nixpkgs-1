From: "Mirza Arnaut" <mirza.arnaut45@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yubikey-touch-detector: move from programs to services, add packages
Date: Thu, 09 Jan 2025 00:23:30 +0000
Message-ID: <372250.patch.7a7398c4f294@nixpkgs.nixlore.dev>
In-Reply-To: <372250@nixpkgs.nixlore.dev>
References: <372250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372250/commits/7a7398c4f2949402d420b7bb7f63e4d979fbc442
X-GitHub-Login: arunoruto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since yubikey-touch-detector is more of a service running in the
background, I propose to move to the services section under misc.
I also added a package option to enable custom packages to be run
instead of the default one.
---
 nixos/modules/module-list.nix                 |  1 +
 .../programs/yubikey-touch-detector.nix       | 24 +++----
 .../services/misc/yubikey-touch-detector.nix  | 63 +++++++++++++++++++
 3 files changed, 72 insertions(+), 16 deletions(-)
 create mode 100644 nixos/modules/services/misc/yubikey-touch-detector.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 98340036f7b6..115d8d88c778 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -870,6 +870,7 @@
   ./services/misc/weechat.nix
   ./services/misc/workout-tracker.nix
   ./services/misc/xmrig.nix
+  ./services/misc/yubikey-touch-detector.nix
   ./services/misc/zoneminder.nix
   ./services/misc/zookeeper.nix
   ./services/monitoring/alerta.nix
diff --git a/nixos/modules/programs/yubikey-touch-detector.nix b/nixos/modules/programs/yubikey-touch-detector.nix
index 42beabbc4e94..90fd60184d41 100644
--- a/nixos/modules/programs/yubikey-touch-detector.nix
+++ b/nixos/modules/programs/yubikey-touch-detector.nix
@@ -43,21 +43,13 @@ in
   };
 
   config = lib.mkIf cfg.enable {
-    systemd.packages = [ pkgs.yubikey-touch-detector ];
-
-    systemd.user.services.yubikey-touch-detector = {
-      path = [ pkgs.gnupg ];
-
-      environment = {
-        YUBIKEY_TOUCH_DETECTOR_LIBNOTIFY = builtins.toString cfg.libnotify;
-        YUBIKEY_TOUCH_DETECTOR_NOSOCKET = builtins.toString (!cfg.unixSocket);
-        YUBIKEY_TOUCH_DETECTOR_VERBOSE = builtins.toString cfg.verbose;
-      };
-
-      wantedBy = [ "graphical-session.target" ];
-    };
-    systemd.user.sockets.yubikey-touch-detector = {
-      wantedBy = [ "sockets.target" ];
-    };
+    services.yubikey-touch-detector = cfg;
+
+    warnings = [
+      ''
+        The module programs.yubikey-touch-detector is deprecated.
+        Please use services.yubikey-touch-detector instead.
+      ''
+    ];
   };
 }
diff --git a/nixos/modules/services/misc/yubikey-touch-detector.nix b/nixos/modules/services/misc/yubikey-touch-detector.nix
new file mode 100644
index 000000000000..6391e00d62bb
--- /dev/null
+++ b/nixos/modules/services/misc/yubikey-touch-detector.nix
@@ -0,0 +1,63 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+let
+  inherit (lib) types;
+  cfg = config.services.yubikey-touch-detector;
+in
+{
+  options.services.yubikey-touch-detector = {
+
+    enable = lib.mkEnableOption "yubikey-touch-detector";
+
+    package = lib.mkPackageOption pkgs "yubikey-touch-detector" { };
+
+    libnotify = lib.mkOption {
+      # This used to be true previously and using libnotify would be a sane default.
+      default = true;
+      type = types.bool;
+      description = ''
+        If set to true, yubikey-touch-detctor will send notifications using libnotify
+      '';
+    };
+
+    unixSocket = lib.mkOption {
+      default = true;
+      type = types.bool;
+      description = ''
+        If set to true, yubikey-touch-detector will send notifications to a unix socket
+      '';
+    };
+
+    verbose = lib.mkOption {
+      default = false;
+      type = types.bool;
+      description = ''
+        Enables verbose logging
+      '';
+    };
+
+  };
+
+  config = lib.mkIf cfg.enable {
+    systemd.packages = [ cfg.package ];
+
+    systemd.user.services.yubikey-touch-detector = {
+      path = [ pkgs.gnupg ];
+
+      environment = {
+        YUBIKEY_TOUCH_DETECTOR_LIBNOTIFY = builtins.toString cfg.libnotify;
+        YUBIKEY_TOUCH_DETECTOR_NOSOCKET = builtins.toString (!cfg.unixSocket);
+        YUBIKEY_TOUCH_DETECTOR_VERBOSE = builtins.toString cfg.verbose;
+      };
+
+      wantedBy = [ "graphical-session.target" ];
+    };
+    systemd.user.sockets.yubikey-touch-detector = {
+      wantedBy = [ "sockets.target" ];
+    };
+  };
+}
