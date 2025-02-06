From: "Mirza Arnaut" <mirza.arnaut45@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/beszel-agent: init
Date: Thu, 06 Feb 2025 22:12:26 +0000
Message-ID: <379932.patch.54ef786e832a@nixpkgs.nixlore.dev>
In-Reply-To: <379932@nixpkgs.nixlore.dev>
References: <379932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379932/commits/54ef786e832a26f29d9509c9f9c7c8e26c180925
X-GitHub-Login: arunoruto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                |  1 +
 nixos/modules/services/monitoring/beszel.nix | 94 ++++++++++++++++++++
 2 files changed, 95 insertions(+)
 create mode 100644 nixos/modules/services/monitoring/beszel.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 98340036f7b6..2ebd91cd8f0a 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -877,6 +877,7 @@
   ./services/monitoring/apcupsd.nix
   ./services/monitoring/arbtt.nix
   ./services/monitoring/below.nix
+  ./services/monitoring/beszel.nix
   ./services/monitoring/bosun.nix
   ./services/monitoring/cadvisor.nix
   ./services/monitoring/certspotter.nix
diff --git a/nixos/modules/services/monitoring/beszel.nix b/nixos/modules/services/monitoring/beszel.nix
new file mode 100644
index 000000000000..65e25e1bf5c9
--- /dev/null
+++ b/nixos/modules/services/monitoring/beszel.nix
@@ -0,0 +1,94 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+{
+  meta.maintainers = with lib.maintainers; [ arunoruto ];
+
+  options.services.beszel-agent = {
+    enable = lib.mkEnableOption "Enable the beszel agent service";
+    package = lib.mkPackageOption pkgs "beszel" { };
+    port = lib.mkOption {
+      type = lib.types.port;
+      default = 45876;
+      description = "The port for the beszel agent service";
+    };
+    key = lib.mkOption {
+      type = lib.types.str;
+      default = null;
+      description = "The raw value of the key";
+    };
+    keyFile = lib.mkOption {
+      type = lib.types.path or lib.types.str;
+      default = null;
+      description = "The file location where the key for the beszel agent service is located";
+    };
+    extraFilesystems = lib.mkOption {
+      type = lib.types.listOf lib.types.str;
+      default = [ ];
+      description = "The extra filesystems to be mounted";
+    };
+    gpu = lib.mkEnableOption "Enable GPU support";
+    logLevel = lib.mkOption {
+      type = lib.types.enum [
+        "debug"
+        "info"
+        "warn"
+        "error"
+      ];
+      default = "info";
+      description = "The log level for the beszel agent service. Valid values are debug, info, warn, error.";
+    };
+  };
+
+  config =
+    let
+      cfg = config.services.beszel-agent;
+    in
+    lib.mkIf cfg.enable {
+      systemd = {
+        services.beszel-agent = {
+          # This ensures that nvidia-smi is in the path if GPU=true
+          path = [ "/run/current-system/sw" ];
+          unitConfig = {
+            Description = "Beszel Agent Service";
+            Wants = "network-online.target";
+            After = "network-online.target";
+          };
+          serviceConfig = {
+            Environment = lib.lists.map (x: ''"${x}"'') [
+              "LOG_LEVEL=${cfg.logLevel}"
+              "PORT=${builtins.toString cfg.port}"
+              "KEY=${cfg.key}"
+              "KEY_FILE=${cfg.keyFile}"
+              "GPU=${if cfg.gpu then "true" else "false"}"
+              "EXTRA_FILESYSTEMS=${lib.strings.concatStringsSep "," cfg.extraFilesystems}"
+            ];
+            ExecStart = "${cfg.package}/bin/beszel-agent";
+            # User = "beszel";
+            Restart = "on-failure";
+            RestartSec = "5";
+            StateDirectory = "beszel-agent";
+
+            # Security/sandboxing settings
+            KeyringMode = "private";
+            LockPersonality = "yes";
+            NoNewPrivileges = "yes";
+            PrivateTmp = "yes";
+            ProtectClock = "yes";
+            ProtectHome = "read-only";
+            ProtectHostname = "yes";
+            ProtectKernelLogs = "yes";
+            ProtectKernelTunables = "yes";
+            ProtectSystem = "strict";
+            RemoveIPC = "yes";
+            RestrictSUIDSGID = "true";
+            SystemCallArchitectures = "native";
+          };
+          wantedBy = [ "multi-user.target" ];
+        };
+      };
+    };
+}
