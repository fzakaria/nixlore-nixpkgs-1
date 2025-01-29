From: "Shawn8901" <shawn8901@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grafanaPlugin.victoriametrics-metrics-datasource: init at 0.13.1
Date: Wed, 29 Jan 2025 20:27:46 +0000
Message-ID: <377809.patch.97e24c6a937b@nixpkgs.nixlore.dev>
In-Reply-To: <377809@nixpkgs.nixlore.dev>
References: <377809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377809/commits/97e24c6a937bf90d2bb05ae688e531c6e2479215
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/monitoring/grafana/plugins/plugins.nix |  1 +
 .../victoriametrics-metrics-datasource/default.nix  | 13 +++++++++++++
 2 files changed, 14 insertions(+)
 create mode 100644 pkgs/servers/monitoring/grafana/plugins/victoriametrics-metrics-datasource/default.nix

diff --git a/pkgs/servers/monitoring/grafana/plugins/plugins.nix b/pkgs/servers/monitoring/grafana/plugins/plugins.nix
index 2a18348cd68a..dd1eb386cbcf 100644
--- a/pkgs/servers/monitoring/grafana/plugins/plugins.nix
+++ b/pkgs/servers/monitoring/grafana/plugins/plugins.nix
@@ -29,6 +29,7 @@
   redis-explorer-app = callPackage ./redis-explorer-app { };
   ventura-psychrometric-panel = callPackage ./ventura-psychrometric-panel { };
   victoriametrics-logs-datasource = callPackage ./victoriametrics-logs-datasource { };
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
