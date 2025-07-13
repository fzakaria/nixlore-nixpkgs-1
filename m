From: "Shawn8901" <shawn8901@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nixos/vlagent: init
Date: Sun, 13 Jul 2025 22:11:52 +0000
Message-ID: <424934.patch.37deae36ba72@nixpkgs.nixlore.dev>
In-Reply-To: <424934@nixpkgs.nixlore.dev>
References: <424934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424934/commits/37deae36ba72330d4ad2c5d88d6748caaf5206aa
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                 |   1 +
 nixos/modules/services/monitoring/vlagent.nix | 132 ++++++++++++++++++
 2 files changed, 133 insertions(+)
 create mode 100644 nixos/modules/services/monitoring/vlagent.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 5ab57bd30aed..6feab6e856d2 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1032,6 +1032,7 @@
   ./services/monitoring/ups.nix
   ./services/monitoring/uptime-kuma.nix
   ./services/monitoring/uptime.nix
+  ./services/monitoring/vlagent.nix
   ./services/monitoring/vmagent.nix
   ./services/monitoring/vmalert.nix
   ./services/monitoring/vnstat.nix
diff --git a/nixos/modules/services/monitoring/vlagent.nix b/nixos/modules/services/monitoring/vlagent.nix
new file mode 100644
index 000000000000..93aa6b272c71
--- /dev/null
+++ b/nixos/modules/services/monitoring/vlagent.nix
@@ -0,0 +1,132 @@
+{
+  config,
+  pkgs,
+  lib,
+  utils,
+  ...
+}:
+
+let
+  cfg = config.services.vlagent;
+
+  startCLIList = [
+    (lib.getExe cfg.package)
+  ]
+  ++ lib.optionals (cfg.remoteWrite.url != null) [
+    "-remoteWrite.url=${cfg.remoteWrite.url}"
+    "-remoteWrite.tmpDataPath=%C/vlagent/remote_write_tmp"
+  ]
+  ++ lib.optionals (cfg.remoteWrite.basicAuthPasswordFile != null) [
+    "-remoteWrite.basicAuth.passwordFile=%d/remote_write_basic_auth_password"
+  ]
+  ++ lib.optionals (cfg.remoteWrite.basicAuthUsername != null) [
+    "-remoteWrite.basicAuth.username=${cfg.remoteWrite.basicAuthUsername}"
+  ]
+  ++ lib.optionals (cfg.remoteWrite.maxDiskUsagePerUrl != null) [
+    "-remoteWrite.maxDiskUsagePerUrl=${cfg.remoteWrite.maxDiskUsagePerUrl}"
+  ];
+in
+{
+  meta = {
+    maintainers = [ lib.maintainers.shawn8901 ];
+  };
+
+  options.services.vlagent = {
+    enable = lib.mkOption {
+      type = lib.types.bool;
+      default = false;
+      description = ''
+        Whether to enable VictoriaMetrics's `vlagent`.
+
+        `vlagent` is a tiny agent which helps you collect logs from various sources and store them in VictoriaLogs .
+      '';
+    };
+
+    package = lib.mkPackageOption pkgs "vlagent" { };
+
+    remoteWrite = {
+      url = lib.mkOption {
+        default = null;
+        type = lib.types.nullOr lib.types.str;
+        description = ''
+          Endpoint for the victorialogs instance
+        '';
+      };
+      maxDiskUsagePerUrl = lib.mkOption {
+        default = null;
+        type = lib.types.nullOr lib.types.str;
+        description = ''
+          The maximum file-based buffer size in bytes. Supports the following optional suffixes for size values: KB, MB, GB, TB, KiB, MiB, GiB, TiB.
+          See docs for more infomations: <https://docs.victoriametrics.com/vlagent.html#advanced-usage>
+        '';
+      };
+      basicAuthUsername = lib.mkOption {
+        default = null;
+        type = lib.types.nullOr lib.types.str;
+        description = ''
+          Basic Auth username used to connect to remote_write endpoint
+        '';
+      };
+      basicAuthPasswordFile = lib.mkOption {
+        default = null;
+        type = lib.types.nullOr lib.types.str;
+        description = ''
+          File that contains the Basic Auth password used to connect to remote_write endpoint
+        '';
+      };
+    };
+
+    openFirewall = lib.mkOption {
+      type = lib.types.bool;
+      default = false;
+      description = ''
+        Whether to open the firewall for the default ports.
+      '';
+    };
+
+    extraArgs = lib.mkOption {
+      type = lib.types.listOf lib.types.str;
+      default = [ ];
+      description = ''
+        Extra args to pass to `vlagent`. See the docs:
+        <https://docs.victoriametrics.com/vlagent.html#advanced-usage>
+        or {command}`vlagent -help` for more information.
+      '';
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+
+    assertions = [
+      {
+        assertion =
+          (cfg.remoteWrite.basicAuthUsername == null && cfg.remoteWrite.basicAuthPasswordFile == null)
+          || (cfg.remoteWrite.basicAuthUsername != null && cfg.remoteWrite.basicAuthPasswordFile != null);
+        message = "Both basicAuthUsername and basicAuthPasswordFile must be set together to enable basicAuth functionality, or neither should be set.";
+      }
+    ];
+
+    networking.firewall.allowedTCPPorts = lib.mkIf cfg.openFirewall [ 9429 ];
+
+    systemd.services.vlagent = {
+      wantedBy = [ "multi-user.target" ];
+      after = [ "network.target" ];
+      description = "vlagent system service";
+      serviceConfig = {
+        DynamicUser = true;
+        User = "vlagent";
+        Group = "vlagent";
+        Type = "simple";
+        Restart = "on-failure";
+        CacheDirectory = "vlagent";
+        ExecStart = lib.concatStringsSep " " [
+          (lib.escapeShellArgs startCLIList)
+          (utils.escapeSystemdExecArgs cfg.extraArgs)
+        ];
+        LoadCredential = lib.optional (
+          cfg.remoteWrite.basicAuthPasswordFile != null
+        ) "remote_write_basic_auth_password:${cfg.remoteWrite.basicAuthPasswordFile}";
+      };
+    };
+  };
+}
