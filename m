From: "Cassie Cheung" <me@soopy.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tiny-dfr: init module
Date: Fri, 12 Jul 2024 13:36:21 +0000
Message-ID: <326553.patch.fc1739807ed1@nixpkgs.nixlore.dev>
In-Reply-To: <326553@nixpkgs.nixlore.dev>
References: <326553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326553/commits/fc1739807ed1e66e82dc032c847c3869c757d295
X-GitHub-Login: soopyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2411.section.md   |   2 +
 nixos/modules/module-list.nix                 |   1 +
 nixos/modules/services/hardware/tiny-dfr.nix  | 127 ++++++++++++++++++
 3 files changed, 130 insertions(+)
 create mode 100644 nixos/modules/services/hardware/tiny-dfr.nix

diff --git a/nixos/doc/manual/release-notes/rl-2411.section.md b/nixos/doc/manual/release-notes/rl-2411.section.md
index a57633fae2d1..a738c35d6de6 100644
--- a/nixos/doc/manual/release-notes/rl-2411.section.md
+++ b/nixos/doc/manual/release-notes/rl-2411.section.md
@@ -150,6 +150,8 @@
 
 - [Glance](https://github.com/glanceapp/glance), a self-hosted dashboard that puts all your feeds in one place. Available as [services.glance](option.html#opt-services.glance).
 
+- [tiny-dfr](https://github.com/WhatAmISupposedToPutHere/tiny-dfr), a tiny Apple touchbar display daemon. Available as [services.tiny-dfr](option.html#opt-services.tiny-dfr)
+
 - [Apache Tika](https://github.com/apache/tika), a toolkit that detects and extracts metadata and text from over a thousand different file types. Available as [services.tika](option.html#opt-services.tika).
 
 - [Misskey](https://misskey-hub.net/en/), an interplanetary microblogging platform. Available as [services.misskey](options.html#opt-services.misskey).
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 6ac03cca94e9..e392d87d9492 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -615,6 +615,7 @@
   ./services/hardware/thermald.nix
   ./services/hardware/thinkfan.nix
   ./services/hardware/throttled.nix
+  ./services/hardware/tiny-dfr.nix
   ./services/hardware/tlp.nix
   ./services/hardware/trezord.nix
   ./services/hardware/triggerhappy.nix
diff --git a/nixos/modules/services/hardware/tiny-dfr.nix b/nixos/modules/services/hardware/tiny-dfr.nix
new file mode 100644
index 000000000000..beb4ec4bb9ec
--- /dev/null
+++ b/nixos/modules/services/hardware/tiny-dfr.nix
@@ -0,0 +1,127 @@
+{
+  config,
+  pkgs,
+  lib,
+  ...
+}:
+let
+  inherit (lib) mkOption types;
+
+  toml = pkgs.formats.toml { };
+  filterConfig = lib.filterAttrsRecursive (_: v: v != null);
+  configFile = toml.generate "tiny-dfr.conf" (filterConfig cfg.settings);
+
+  cfg = config.services.tiny-dfr;
+in
+{
+  options = {
+    services.tiny-dfr = {
+      enable = lib.mkEnableOption "tiny-dfr, a tiny Apple touchbar daemon";
+      package = lib.mkPackageOption pkgs "tiny-dfr" { };
+
+      settings = mkOption {
+        description = ''
+          Freeform settings for tiny-dfr.
+
+          See [the template config](https://github.com/WhatAmISupposedToPutHere/tiny-dfr/blob/master/share/tiny-dfr/config.toml)
+          for a list of available options.
+
+          Passing `null` as a value will cause the key to not be set and the value from the template to be used.
+        '';
+        default = { };
+        type = types.submodule {
+          freeformType = toml.type;
+          options = {
+            MediaLayerDefault = mkOption {
+              description = "Whether the media layer (non-Fn keys) should be displayed by default. Hold the fn key to change layers.";
+              type = types.nullOr types.bool;
+              default = false;
+              example = true;
+            };
+            ShowButtonOutlines = mkOption {
+              description = "Whether to show the outline around icons.";
+              type = types.nullOr types.bool;
+              default = true;
+              example = false;
+            };
+            EnablePixelShift = mkOption {
+              description = "Shift the entire touchbar screen by a small amount periodically.";
+              type = types.nullOr types.bool;
+              default = false;
+              example = true;
+            };
+            FontTemplate = mkOption {
+              description = ''
+                The fontconfig pattern to use.
+
+                See the "Font Names" section in [the fontconfig docs](https://www.freedesktop.org/software/fontconfig/fontconfig-user.html)
+                for more information.
+              '';
+              type = types.nullOr types.str;
+              default = "";
+              example = ":bold";
+            };
+            AdaptiveBrightness = mkOption {
+              description = "Whether the touchbar screen should follow the primary screen's brightness.";
+              type = types.nullOr types.bool;
+              default = null;
+              example = true;
+            };
+            ActiveBrightness = mkOption {
+              description = "The brightness to use when adaptive brightness is disabled.";
+              type = types.nullOr types.ints.u8;
+              default = null;
+              example = 155;
+            };
+          };
+        };
+      };
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    services.udev.packages = [ cfg.package ];
+
+    # TODO: migrate to systemd.packages
+    systemd.services.tiny-dfr =
+      let
+        backlightDevices = [
+          "dev-tiny_dfr_display.device"
+          "dev-tiny_dfr_backlight.device"
+          "dev-tiny_dfr_display_backlight.device"
+        ];
+      in
+      {
+        enable = true;
+        description = "Tiny Apple Silicon touch bar daemon";
+        after = [
+          "systemd-user-sessions.service"
+          "getty@tty1.service"
+          "plymouth-quit.service"
+          "systemd-logind.service"
+        ] ++ backlightDevices;
+        bindsTo = backlightDevices;
+        startLimitIntervalSec = 30;
+        startLimitBurst = 2;
+        restartTriggers = [
+          cfg.package
+          configFile
+        ];
+        serviceConfig = {
+          Type = "simple";
+          ExecStart = lib.getExe cfg.package;
+        };
+      };
+
+    systemd.units = {
+      "systemd-backlight@backlight:228200000.display-pipe.0.service" = { };
+      "systemd-backlight@backlight:appletb_backlight.service" = { };
+    };
+
+    environment.etc."tiny-dfr/config.toml" = {
+      source = configFile;
+    };
+  };
+
+  meta.maintainers = with lib.maintainers; [ soopyc ];
+}
