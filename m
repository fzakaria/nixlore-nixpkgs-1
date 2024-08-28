From: "PopeRigby" <poperigby@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/lact: init module
Date: Wed, 28 Aug 2024 23:02:28 +0000
Message-ID: <338059.patch.2685904c8825@nixpkgs.nixlore.dev>
In-Reply-To: <338059@nixpkgs.nixlore.dev>
References: <338059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338059/commits/2685904c8825334ab0163330fd63e28c24f2b03d
X-GitHub-Login: poperigby
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Supersedes #317611
---
 .../manual/release-notes/rl-2411.section.md   |   2 +
 nixos/modules/module-list.nix                 |   1 +
 nixos/modules/services/hardware/lact.nix      | 112 ++++++++++++++++++
 3 files changed, 115 insertions(+)
 create mode 100644 nixos/modules/services/hardware/lact.nix

diff --git a/nixos/doc/manual/release-notes/rl-2411.section.md b/nixos/doc/manual/release-notes/rl-2411.section.md
index a3ed649fb21e..a39abff953f7 100644
--- a/nixos/doc/manual/release-notes/rl-2411.section.md
+++ b/nixos/doc/manual/release-notes/rl-2411.section.md
@@ -401,6 +401,8 @@
 - `security.pam.u2f` now follows RFC42.
   All module options are now settable through the freeform `.settings`.
 
+- Added module for [LACT](https://github.com/ilya-zlobintsev/LACT), with settings, and the option to enable GPU overclocking.
+
 - Gollum was upgraded to major version 6. Read their [migration notes](https://github.com/gollum/gollum/wiki/6.0-Release-Notes).
 
 - The hooks `yarnConfigHook` and `yarnBuildHook` were added. These should replace `yarn2nix.mkYarnPackage` and other `yarn2nix` related tools. The motivation to get rid of `yarn2nix` tools is the fact that they are too complex and hard to maintain, and they rely upon too much Nix evaluation which is problematic if import-from-derivation is not allowed (see more details at [#296856](https://github.com/NixOS/nixpkgs/issues/296856). The transition from `mkYarnPackage` to `yarn{Config,Build}Hook` is tracked at [#324246](https://github.com/NixOS/nixpkgs/issues/324246).
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index a34a890c14ae..49613b048e57 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -591,6 +591,7 @@
   ./services/hardware/irqbalance.nix
   ./services/hardware/joycond.nix
   ./services/hardware/kanata.nix
+  ./services/hardware/lact.nix
   ./services/hardware/lcd.nix
   ./services/hardware/libinput.nix
   ./services/hardware/lirc.nix
diff --git a/nixos/modules/services/hardware/lact.nix b/nixos/modules/services/hardware/lact.nix
new file mode 100644
index 000000000000..0b4a7fb752e5
--- /dev/null
+++ b/nixos/modules/services/hardware/lact.nix
@@ -0,0 +1,112 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
+let
+  inherit (lib)
+    getExe
+    maintainers
+    mapAttrs
+    mkEnableOption
+    mkIf
+    mkMerge
+    mkOption
+    mkOptionDefault
+    types
+    ;
+
+  cfg = config.services.lact;
+  settingsFormat = pkgs.formats.yaml { };
+
+  configFile =
+    if cfg.configFile == null then
+      settingsFormat.generate "config.yaml" cfg.settings
+    else
+      cfg.configFile;
+in
+{
+  options.services.lact = {
+    enable = mkEnableOption "LACT, for controlling AMD GPUs";
+    gpuOverclock = {
+      enable = mkEnableOption "GPU overclocking";
+      ppfeaturemask = mkOption {
+        type = types.str;
+        default = "0xfffd7fff";
+        example = "0xffffffff";
+        description = ''
+          Sets the `amdgpu.ppfeaturemask` kernel option. In particular, it is used here to set the
+          overdrive bit. Default is `0xfffd7fff` as it is less likely to cause flicker issues. Setting
+          it to `0xffffffff` enables all features.
+        '';
+      };
+    };
+    configFile = mkOption {
+      type = types.nullOr types.path;
+      default = null;
+      description = ''
+        Path to a LACT `config.yaml`. Mutually exclusive with the `settings` option.
+
+        It is recommended to run the LACT GUI, generate your configuration there,
+        and then use it here.
+      '';
+    };
+    settings = mkOption {
+      type = settingsFormat.type;
+      default = mapAttrs (n: mkOptionDefault) {
+        daemon = {
+          log_level = "info";
+          admin_groups = [
+            "wheel"
+            "sudo"
+          ];
+          disable_clocks_cleanup = false;
+        };
+        apply_settings_timer = 5;
+        gpus = { };
+      };
+      description = ''
+        LACT configuration as an attribute set.
+
+        It is recommended to run the LACT GUI, generate your configuration there,
+        and then copy it into `settings`.
+      '';
+    };
+  };
+
+  config = mkIf cfg.enable (mkMerge [
+    {
+      assertions = [
+        {
+          assertion = (cfg.settings != { }) != (cfg.configFile != null);
+          message = "The `settings` and `configFile` options are mutually exclusive.";
+        }
+      ];
+
+      environment.etc."lact/config.yaml".source = configFile;
+
+      # Copied from https://github.com/ilya-zlobintsev/LACT/blob/master/res/lactd.service
+      systemd.services.lactd = {
+        wantedBy = [ "multi-user.target" ];
+        unitConfig = {
+          Description = "AMDGPU Control Daemon";
+          After = [ "multi-user.target" ];
+        };
+        serviceConfig = {
+          ExecStart = "${getExe pkgs.lact} daemon";
+          Nice = -10;
+        };
+      };
+
+      environment.systemPackages = [ pkgs.lact ];
+    }
+    (mkIf cfg.gpuOverclock.enable {
+      # https://wiki.archlinux.org/title/AMDGPU#Boot_parameter
+      boot.kernelParams = [ "amdgpu.ppfeaturemask=${cfg.gpuOverclock.ppfeaturemask}" ];
+    })
+  ]);
+
+  meta.maintainers = [ maintainers.PopeRigby ];
+}
