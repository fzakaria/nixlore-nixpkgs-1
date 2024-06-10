From: "Jonathan Davies" <jpds@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] nixos/prometheus-exporters: Added kafka exporter
Date: Mon, 10 Jun 2024 13:15:45 +0000
Message-ID: <318792.patch.314b467ac176@nixpkgs.nixlore.dev>
In-Reply-To: <318792@nixpkgs.nixlore.dev>
References: <318792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318792/commits/314b467ac176495e094232a3596a4c0396cb1df8
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../monitoring/prometheus/exporters.nix       |  1 +
 .../monitoring/prometheus/exporters/kafka.nix | 45 +++++++++++++++++++
 2 files changed, 46 insertions(+)
 create mode 100644 nixos/modules/services/monitoring/prometheus/exporters/kafka.nix

diff --git a/nixos/modules/services/monitoring/prometheus/exporters.nix b/nixos/modules/services/monitoring/prometheus/exporters.nix
index 28144b6267c2..35a89ab1bf71 100644
--- a/nixos/modules/services/monitoring/prometheus/exporters.nix
+++ b/nixos/modules/services/monitoring/prometheus/exporters.nix
@@ -79,6 +79,7 @@ let
         "jitsi"
         "json"
         "junos-czerwonk"
+        "kafka"
         "kea"
         "keylight"
         "klipper"
diff --git a/nixos/modules/services/monitoring/prometheus/exporters/kafka.nix b/nixos/modules/services/monitoring/prometheus/exporters/kafka.nix
new file mode 100644
index 000000000000..6fa206d3dae2
--- /dev/null
+++ b/nixos/modules/services/monitoring/prometheus/exporters/kafka.nix
@@ -0,0 +1,45 @@
+{ config, lib, pkgs, ... }:
+
+let
+  cfg = config.services.prometheus.exporters.kafka;
+  inherit (lib)
+    mkIf
+    mkOption
+    mkMerge
+    types
+    concatStringsSep
+    ;
+in {
+  port = 8080;
+
+  extraOpts = {
+    package = lib.mkPackageOption pkgs "kminion" { };
+
+    environmentFile = mkOption {
+      type = with types; nullOr path;
+      default = null;
+      description = ''
+        File containing the credentials to access the repository, in the
+        format of an EnvironmentFile as described by systemd.exec(5)
+      '';
+    };
+  };
+  serviceOpts = mkMerge ([{
+    serviceConfig = {
+      ExecStart = ''
+        ${lib.getExe cfg.package}
+      '';
+      EnvironmentFile = mkIf (cfg.environmentFile != null) cfg.environmentFile;
+      RestartSec = "5s";
+      RestrictAddressFamilies = [
+        "AF_INET"
+        "AF_INET6"
+      ];
+    };
+  }] ++ [
+    (mkIf config.services.apache-kafka.enable {
+      after = [ "apache-kafka.service" ];
+      requires = [ "apache-kafka.service" ];
+    })
+  ]);
+}
