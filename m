From: "Bonus" <root@bonusplay.pl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/fan2go: init
Date: Fri, 07 Mar 2025 13:26:42 +0000
Message-ID: <387908.patch.9a6f315cae08@nixpkgs.nixlore.dev>
In-Reply-To: <387908@nixpkgs.nixlore.dev>
References: <387908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387908/commits/9a6f315cae0840ff333d7c868852e1b6ebfdf4ab
X-GitHub-Login: BonusPlay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2505.section.md   |  2 +
 nixos/modules/module-list.nix                 |  1 +
 nixos/modules/services/hardware/fan2go.nix    | 77 +++++++++++++++++++
 3 files changed, 80 insertions(+)
 create mode 100644 nixos/modules/services/hardware/fan2go.nix

diff --git a/nixos/doc/manual/release-notes/rl-2505.section.md b/nixos/doc/manual/release-notes/rl-2505.section.md
index e6e7befe7066..a89d74610982 100644
--- a/nixos/doc/manual/release-notes/rl-2505.section.md
+++ b/nixos/doc/manual/release-notes/rl-2505.section.md
@@ -135,6 +135,8 @@
 
 - [Prometheus Node Cert Exporter](https://github.com/amimof/node-cert-exporter), a prometheus exporter to check for SSL cert expiry. Available under [services.prometheus.exporters.node-cert](#opt-services.prometheus.exporters.node-cert.enable).
 
+- [fan2go](https://github.com/markusressel/fan2go), a simple daemon providing dynamic fan speed control based on temperature sensors. Available as [services.fan2go](#opt-services.fan2go.enable).
+
 - [Actual Budget](https://actualbudget.org/), a local-first personal finance app. Available as [services.actual](#opt-services.actual.enable).
 
 - [immich-public-proxy](https://github.com/alangrainger/immich-public-proxy), a proxy for sharing Immich albums without exposing the Immich API. Available as [services.immich-public-proxy](#opt-services.immich-public-proxy.enable).
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index efa81f833fb5..c98f3da3dd0c 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -616,6 +616,7 @@
   ./services/hardware/buffyboard.nix
   ./services/hardware/ddccontrol.nix
   ./services/hardware/display.nix
+  ./services/hardware/fan2go.nix
   ./services/hardware/fancontrol.nix
   ./services/hardware/freefall.nix
   ./services/hardware/fwupd.nix
diff --git a/nixos/modules/services/hardware/fan2go.nix b/nixos/modules/services/hardware/fan2go.nix
new file mode 100644
index 000000000000..1f4e95f1488e
--- /dev/null
+++ b/nixos/modules/services/hardware/fan2go.nix
@@ -0,0 +1,77 @@
+{
+  lib,
+  config,
+  pkgs,
+  ...
+}:
+let
+  cfg = config.services.fan2go;
+  settingsFormat = pkgs.formats.yaml { };
+  configFile = settingsFormat.generate "config.yaml" cfg.settings;
+in
+{
+  options.services.fan2go = {
+    enable = lib.mkEnableOption "fan2go";
+
+    package = lib.mkPackageOption pkgs "fan2go" { };
+
+    settings = lib.mkOption {
+      type = settingsFormat.type;
+      example = {
+        fans = [
+          {
+            id = "cpu";
+            hwmon = {
+              platform = "nct6798";
+              rpmChannel = 1;
+              pwmChannel = 1;
+            };
+            neverStop = true;
+            curve = "cpu_curve";
+          }
+        ];
+        sensors = [
+          {
+            id = "cpu_package";
+            hwmon = {
+              platform = "coretemp";
+              index = 1;
+            };
+          }
+        ];
+        curves = [
+          {
+            id = "cpu_curve";
+            linear = {
+              sensor = "cpu_package";
+              min = 40;
+              max = 80;
+            };
+          }
+        ];
+      };
+      description = ''
+        Contents of the fan2go YAML config.
+        Please refer to the [documentation](https://github.com/markusressel/fan2go/blob/master/README.md#configuration).
+      '';
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    systemd.services.fan2go = {
+      description = "fan2go daemon";
+      wantedBy = [ "multi-user.target" ];
+      serviceConfig = {
+        ExecStart = ''
+          ${lib.getExe cfg.package} -c ${configFile}
+        '';
+
+        Restart = "always";
+        RestartSec = "1s";
+        Type = "simple";
+      };
+    };
+  };
+
+  meta.maintainers = with lib.maintainers; [ BonusPlay ];
+}
