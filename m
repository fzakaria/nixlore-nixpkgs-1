From: "Shawn8901" <shawn8901@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grafanaPlugin.victoriametrics-metrics-datasource: init at 0.13.1
Date: Sun, 16 Feb 2025 15:55:59 +0000
Message-ID: <382597.patch.fbd5aea38742@nixpkgs.nixlore.dev>
In-Reply-To: <382597@nixpkgs.nixlore.dev>
References: <382597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382597/commits/fbd5aea387424b8e7c394b236d8ae5ee6cca3c02
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 97e24c6a937bf90d2bb05ae688e531c6e2479215)
---
 pkgs/servers/monitoring/grafana/plugins/plugins.nix |  1 +
 .../victoriametrics-metrics-datasource/default.nix  | 13 +++++++++++++
 2 files changed, 14 insertions(+)
 create mode 100644 pkgs/servers/monitoring/grafana/plugins/victoriametrics-metrics-datasource/default.nix

diff --git a/pkgs/servers/monitoring/grafana/plugins/plugins.nix b/pkgs/servers/monitoring/grafana/plugins/plugins.nix
index 0a14dfab1559..93b4ab67acaa 100644
--- a/pkgs/servers/monitoring/grafana/plugins/plugins.nix
+++ b/pkgs/servers/monitoring/grafana/plugins/plugins.nix
@@ -28,6 +28,7 @@
   redis-datasource = callPackage ./redis-datasource { };
   redis-explorer-app = callPackage ./redis-explorer-app { };
   ventura-psychrometric-panel = callPackage ./ventura-psychrometric-panel { };
+  victoriametrics-metrics-datasource = callPackage ./victoriametrics-metrics-datasource { };
   volkovlabs-echarts-panel = callPackage ./volkovlabs-echarts-panel { };
   volkovlabs-form-panel = callPackage ./volkovlabs-form-panel { };
   volkovlabs-rss-datasource = callPackage ./volkovlabs-rss-datasource { };
diff --git a/pkgs/servers/monitoring/grafana/plugins/victoriametrics-metrics-datasource/default.nix b/pkgs/servers/monitoring/grafana/plugins/victoriametrics-metrics-datasource/default.nix
new file mode 100644
index 000000000000..782bcb304aa6
--- /dev/null
+++ b/pkgs/servers/monitoring/grafana/plugins/victoriametrics-metrics-datasource/default.nix
@@ -0,0 +1,13 @@
+{ grafanaPlugin, lib }:
+
+grafanaPlugin {
+  pname = "victoriametrics-metrics-datasource";
+  version = "0.13.1";
+  zipHash = "sha256-n1LskeOzp32LZS3PcsRh8FwQVBFVlzczfO2aGbEClSo=";
+  meta = {
+    description = "VictoriaMetrics metrics datasource for Grafana";
+    license = lib.licenses.agpl3Only;
+    maintainers = [ lib.maintainers.shawn8901 ];
+    platforms = lib.platforms.unix;
+  };
+}
