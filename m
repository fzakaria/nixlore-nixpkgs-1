From: "Sam Willcocks" <sam@wlcx.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grafanaPlugins.victoriametrics-logs-datasource: init at 0.14.3
Date: Wed, 26 Feb 2025 11:58:15 +0000
Message-ID: <385233.patch.8c7a5cfac428@nixpkgs.nixlore.dev>
In-Reply-To: <385233@nixpkgs.nixlore.dev>
References: <385233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385233/commits/8c7a5cfac428e03cb45203b451ce1623763a00b3
X-GitHub-Login: wlcx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b6ed862e65772fab57f460f5670a518b5bae0ef5)
---
 pkgs/servers/monitoring/grafana/plugins/plugins.nix |  1 +
 .../victoriametrics-logs-datasource/default.nix     | 13 +++++++++++++
 2 files changed, 14 insertions(+)
 create mode 100644 pkgs/servers/monitoring/grafana/plugins/victoriametrics-logs-datasource/default.nix

diff --git a/pkgs/servers/monitoring/grafana/plugins/plugins.nix b/pkgs/servers/monitoring/grafana/plugins/plugins.nix
index 93b4ab67acaa..dd1eb386cbcf 100644
--- a/pkgs/servers/monitoring/grafana/plugins/plugins.nix
+++ b/pkgs/servers/monitoring/grafana/plugins/plugins.nix
@@ -28,6 +28,7 @@
   redis-datasource = callPackage ./redis-datasource { };
   redis-explorer-app = callPackage ./redis-explorer-app { };
   ventura-psychrometric-panel = callPackage ./ventura-psychrometric-panel { };
+  victoriametrics-logs-datasource = callPackage ./victoriametrics-logs-datasource { };
   victoriametrics-metrics-datasource = callPackage ./victoriametrics-metrics-datasource { };
   volkovlabs-echarts-panel = callPackage ./volkovlabs-echarts-panel { };
   volkovlabs-form-panel = callPackage ./volkovlabs-form-panel { };
diff --git a/pkgs/servers/monitoring/grafana/plugins/victoriametrics-logs-datasource/default.nix b/pkgs/servers/monitoring/grafana/plugins/victoriametrics-logs-datasource/default.nix
new file mode 100644
index 000000000000..1bd5ea435b21
--- /dev/null
+++ b/pkgs/servers/monitoring/grafana/plugins/victoriametrics-logs-datasource/default.nix
@@ -0,0 +1,13 @@
+{ grafanaPlugin, lib }:
+
+grafanaPlugin {
+  pname = "victoriametrics-logs-datasource";
+  version = "0.14.3";
+  zipHash = "sha256-g/ntmNyWJ9h/eYpZ0gqiESvVfm2fU6/Ci8R7FHIV7AQ=";
+  meta = {
+    description = "Grafana datasource for VictoriaLogs";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ samw ];
+    platforms = lib.platforms.unix;
+  };
+}
