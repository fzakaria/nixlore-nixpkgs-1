From: "nat" <nat@nekopon.pl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] nixos/zcfan: init
Date: Tue, 12 Aug 2025 23:09:10 +0000
Message-ID: <433230.patch.d83299017ee1@nixpkgs.nixlore.dev>
In-Reply-To: <433230@nixpkgs.nixlore.dev>
References: <433230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433230/commits/d83299017ee17dc5528d8231146e6f07f9f76f1e
X-GitHub-Login: surfaceflinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix             |   1 +
 nixos/modules/services/hardware/zcfan.nix | 149 ++++++++++++++++++++++
 2 files changed, 150 insertions(+)
 create mode 100644 nixos/modules/services/hardware/zcfan.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 149e80a60f7a..67c3af20ec19 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -775,6 +775,7 @@
   ./services/hardware/usbrelayd.nix
   ./services/hardware/vdr.nix
   ./services/hardware/watt.nix
+  ./services/hardware/zcfan.nix
   ./services/home-automation/deye-dummycloud.nix
   ./services/home-automation/ebusd.nix
   ./services/home-automation/esphome.nix
diff --git a/nixos/modules/services/hardware/zcfan.nix b/nixos/modules/services/hardware/zcfan.nix
new file mode 100644
index 000000000000..7a8f6f0b6a68
--- /dev/null
+++ b/nixos/modules/services/hardware/zcfan.nix
@@ -0,0 +1,149 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+let
+  cfg = config.services.zcfan;
+
+  configText = lib.concatStrings (
+    lib.mapAttrsToList (
+      name: value: lib.concatMapStrings (item: "${name} ${toString item}\n") (lib.toList value)
+    ) cfg.settings
+  );
+in
+{
+  options = {
+    services.zcfan = {
+      enable = lib.mkEnableOption "zero-configuration fan daemon for ThinkPads (zcfan)";
+
+      settings = lib.mkOption {
+        type = lib.types.attrsOf (
+          lib.types.oneOf [
+            lib.types.int
+            lib.types.str
+            (lib.types.listOf (
+              lib.types.oneOf [
+                lib.types.int
+                lib.types.str
+              ]
+            ))
+          ]
+        );
+        default = { };
+        example = lib.literalExpression ''
+          {
+            max_temp = 85;
+            med_temp = 70;
+            low_temp = 55;
+            temp_hysteresis = 20;
+            ignore_sensor = [ "nvme" "BAT0" ];
+          }
+        '';
+        description = ''
+          Options written to {file}`/etc/zcfan.conf`. See
+          {manpage}`zcfan(1)` and the
+          [project readme](https://github.com/cdown/zcfan/tree/master?tab=readme-ov-file#usage)
+          for the supported options.
+
+          List values are written as repeated lines, which is needed for
+          `ignore_sensor`.
+        '';
+      };
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    assertions = [
+      {
+        assertion = !config.services.thinkfan.enable;
+        message = ''
+          You have set services.zcfan.enable = true;
+          which conflicts with services.thinkfan.enable = true;
+        '';
+      }
+    ];
+
+    environment.systemPackages = [ pkgs.zcfan ];
+    environment.etc."zcfan.conf".text = configText;
+
+    systemd.services = {
+      zcfan = {
+        description = "Zero-configuration fan control for ThinkPad";
+        wantedBy = [ "multi-user.target" ];
+        conflicts = [ "thinkfan.service" ];
+        restartTriggers = [ config.environment.etc."zcfan.conf".source ];
+        serviceConfig = {
+          ExecStart = lib.getExe pkgs.zcfan;
+          Restart = "on-failure";
+          RestartSec = "30s";
+          TimeoutStopSec = 2;
+
+          # Hardening
+          CapabilityBoundingSet = [ "" ];
+          LockPersonality = true;
+          MemoryDenyWriteExecute = true;
+          NoNewPrivileges = true;
+          PrivateDevices = true;
+          PrivateNetwork = true;
+          ProtectClock = true;
+          ProtectControlGroups = true;
+          ProtectHome = true;
+          ProtectHostname = true;
+          ProtectKernelLogs = true;
+          ProtectKernelModules = true;
+          ProtectKernelTunables = true;
+          ProtectSystem = "strict";
+          RestrictAddressFamilies = [ "none" ];
+          RestrictNamespaces = true;
+          RestrictRealtime = true;
+          RestrictSUIDSGID = true;
+          SystemCallArchitectures = [ "native" ];
+          SystemCallFilter = [
+            "@system-service"
+            "~@privileged"
+            "~@resources"
+          ];
+          ReadWritePaths = [
+            "-/proc/acpi/ibm/fan"
+          ];
+        };
+      };
+
+      zcfan-sleep = {
+        description = "Notify zcfan of imminent sleep";
+        before = [ "sleep.target" ];
+        wantedBy = [ "sleep.target" ];
+        serviceConfig = {
+          Type = "oneshot";
+          ExecStart = [
+            "-${lib.getExe' pkgs.procps "pkill"} -x -PWR zcfan"
+            # The signal handler races with sleep, so delay a bit.
+            "${lib.getExe' pkgs.coreutils "sleep"} 1"
+          ];
+        };
+      };
+
+      zcfan-resume = {
+        description = "Reload zcfan after waking up from suspend";
+        after = [
+          "sysinit.target"
+          "suspend.target"
+          "suspend-then-hibernate.target"
+          "hybrid-sleep.target"
+          "hibernate.target"
+        ];
+        wantedBy = [ "sleep.target" ];
+        serviceConfig = {
+          Type = "oneshot";
+          ExecStart = "-${lib.getExe' pkgs.procps "pkill"} -x -USR2 zcfan";
+        };
+      };
+    };
+
+    boot.extraModprobeConfig = "options thinkpad_acpi fan_control=1";
+  };
+
+  meta.maintainers = with lib.maintainers; [ surfaceflinger ];
+}
