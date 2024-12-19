From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/prometheux-exporters/rasdaemon: init
Date: Thu, 19 Dec 2024 14:27:14 +0000
Message-ID: <366558.patch.263aec753994@nixpkgs.nixlore.dev>
In-Reply-To: <366558@nixpkgs.nixlore.dev>
References: <366558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366558/commits/263aec753994a54ac1d6afb062313ca78e59c219
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f6f1febc43645b48659111015e0fb322ddfb0ed5)
---
 .../monitoring/prometheus/exporters.nix       |  1 +
 .../prometheus/exporters/rasdaemon.nix        | 67 +++++++++++++++++++
 2 files changed, 68 insertions(+)
 create mode 100644 nixos/modules/services/monitoring/prometheus/exporters/rasdaemon.nix

diff --git a/nixos/modules/services/monitoring/prometheus/exporters.nix b/nixos/modules/services/monitoring/prometheus/exporters.nix
index 20f0183b752e..818852e22d87 100644
--- a/nixos/modules/services/monitoring/prometheus/exporters.nix
+++ b/nixos/modules/services/monitoring/prometheus/exporters.nix
@@ -73,6 +73,7 @@ let
     "process"
     "pve"
     "py-air-control"
+    "rasdaemon"
     "redis"
     "restic"
     "rspamd"
diff --git a/nixos/modules/services/monitoring/prometheus/exporters/rasdaemon.nix b/nixos/modules/services/monitoring/prometheus/exporters/rasdaemon.nix
new file mode 100644
index 000000000000..9d76ea250824
--- /dev/null
+++ b/nixos/modules/services/monitoring/prometheus/exporters/rasdaemon.nix
@@ -0,0 +1,67 @@
+{
+  config,
+  lib,
+  pkgs,
+  utils,
+  ...
+}:
+
+let
+  inherit (lib)
+    getExe
+    mkOption
+    types
+    ;
+
+  inherit (utils) escapeSystemdExecArgs;
+
+  cfg = config.services.prometheus.exporters.rasdaemon;
+in
+{
+  port = 10029;
+  extraOpts = with types; {
+    databasePath = mkOption {
+      type = path;
+      default = "/var/lib/rasdaemon/ras-mc_event.db";
+      description = ''
+        Path to the RAS daemon machine check event database.
+      '';
+    };
+
+    enabledCollectors = mkOption {
+      type = listOf (enum [
+        "aer"
+        "mce"
+        "mc"
+        "extlog"
+        "devlink"
+        "disk"
+      ]);
+      default = [
+        "aer"
+        "mce"
+        "mc"
+      ];
+      description = ''
+        List of error types to collect from the event database.
+      '';
+    };
+  };
+  serviceOpts = {
+    serviceConfig = {
+      ExecStart = escapeSystemdExecArgs (
+        [
+          (getExe pkgs.prometheus-rasdaemon-exporter)
+          "--address"
+          cfg.listenAddress
+          "--port"
+          (toString cfg.port)
+          "--db"
+          cfg.databasePath
+        ]
+        ++ map (collector: "--collector-${collector}") cfg.enabledCollectors
+        ++ cfg.extraFlags
+      );
+    };
+  };
+}
