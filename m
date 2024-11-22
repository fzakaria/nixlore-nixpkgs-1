From: "Leah Amelia Chen" <hi@pluie.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] nixos/opendeck: init module
Date: Fri, 22 Nov 2024 18:23:05 +0000
Message-ID: <358223.patch.afe52365430b@nixpkgs.nixlore.dev>
In-Reply-To: <358223@nixpkgs.nixlore.dev>
References: <358223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358223/commits/afe52365430b38a05bae641b8f7ae2a4a6567595
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/opendeck.nix | 102 ++++++++++++++++++++++++++++
 1 file changed, 102 insertions(+)
 create mode 100644 nixos/modules/programs/opendeck.nix

diff --git a/nixos/modules/programs/opendeck.nix b/nixos/modules/programs/opendeck.nix
new file mode 100644
index 000000000000..c6bccbf1705c
--- /dev/null
+++ b/nixos/modules/programs/opendeck.nix
@@ -0,0 +1,102 @@
+{
+  config,
+  lib,
+  pkgs,
+}:
+let
+  cfg = config.programs.opendeck;
+  format = pkgs.formats.json { };
+in
+{
+  options.programs.opendeck = {
+    enable = lib.mkEnableOption "OpenDeck, a cross-platform desktop application that provides functionality for stream controller devices. ";
+
+    package = lib.mkPackageOption pkgs "opendeck" { };
+
+    settings = lib.mkOption {
+      type = lib.types.nullOr lib.types.submodule {
+        freeformType = format.type;
+
+        options = {
+          language = lib.mkOption {
+            type = lib.types.str;
+            default = "en";
+            example = "de";
+            description = ''
+              Display language for the OpenDeck.
+
+              While OpenDeck itself is not yet translated, any installed plugins that supports the
+              selected language would display its text in that language.
+            '';
+          };
+          background = lib.mkOption {
+            type = lib.types.bool;
+            default = true;
+            example = false;
+            description = ''
+              Whether OpenDeck should be minimized to tray and run in the background when its window is closed.
+            '';
+          };
+          autolaunch = lib.mkOption {
+            type = lib.types.bool;
+            default = false;
+            example = true;
+            description = ''
+              Whether to automatically start OpenDeck on login.
+            '';
+          };
+          darktheme = lib.mkOption {
+            type = lib.types.bool;
+            default = true;
+            example = false;
+            description = ''
+              Whether to use dark theme for OpenDeck.
+            '';
+          };
+          brightness = lib.mkOption {
+            type = lib.types.ints.between 0 100;
+            default = 50;
+            example = 100;
+            description = ''
+              Brightness of devices connected to OpenDeck.
+            '';
+          };
+          developer = lib.mkOption {
+            type = lib.types.bool;
+            default = false;
+            example = true;
+            description = ''
+              Whether to enable developer mode and features that make plugin debugging and development
+              easier, while also exposing *all* file paths on your device to a local webserver in
+              order to symbolically link plugins.
+            '';
+          };
+        };
+      };
+      default = null;
+      description = "Settings for OpenDeck.";
+    };
+
+    pluginsDir = lib.mkOption {
+      type = lib.types.nullOr lib.types.path;
+      default = null;
+      example = lib.literalExpression ''/path/to/my/plugins'';
+      description = ''
+        Path to a folder containing installed plugins.
+
+        The folder should contain folders that each contain a `manifest.json`, as well as the plugin itself.
+      '';
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    environment.systemPackages = [ cfg.package ];
+    services.udev.packages = [ cfg.package ];
+
+    environment.etc."xdg/opendeck/settings.json".source = format.generate "opendeck-settings.json" cfg.settings;
+
+    systemd.tmpfiles.settings."10-opendeck" = {
+      "etc/xdg/opendeck/plugins"."L+".argument = lib.mkIf (cfg.pluginsDir != null) "${cfg.pluginsDir}";
+    };
+  };
+}
