From: "kashw2" <supra4keanu@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/prometheus-exporters/deluge: fix null coercion if only using `delugePassword`
Date: Sat, 12 Jul 2025 08:22:43 +0000
Message-ID: <424537.patch.c159284c0343@nixpkgs.nixlore.dev>
In-Reply-To: <424537@nixpkgs.nixlore.dev>
References: <424537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424537/commits/c159284c03431f29956d020dacdf3643b3638d54
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/monitoring/prometheus/exporters.nix | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/nixos/modules/services/monitoring/prometheus/exporters.nix b/nixos/modules/services/monitoring/prometheus/exporters.nix
index 6898c8107be6..c911268543e7 100644
--- a/nixos/modules/services/monitoring/prometheus/exporters.nix
+++ b/nixos/modules/services/monitoring/prometheus/exporters.nix
@@ -571,6 +571,22 @@ in
         services.prometheus.exporters.postfix.group = mkDefault config.services.postfix.setgidGroup;
       })
     ]
+    ++ [
+      (mkIf
+        (
+          config.services.prometheus.exporters.deluge.enable
+          && config.services.prometheus.exporters.deluge.delugePasswordFile != null
+        )
+        {
+          system.activationScripts = {
+            deluge-exporter.text = ''
+              mkdir -p /etc/deluge-exporter
+              echo "DELUGE_PASSWORD=$(cat ${config.services.prometheus.exporters.deluge.delugePasswordFile})" > /etc/deluge-exporter/password
+            '';
+          };
+        }
+      )
+    ]
     ++ (mapAttrsToList (
       name: conf:
       mkExporterConf {
