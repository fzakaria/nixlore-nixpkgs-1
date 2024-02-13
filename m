From: "Simonas Kazlauskas" <git@kazlauskas.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/22] grafanaPlugins.volkovlabs-echarts-panel: init at 6.4.1
Date: Tue, 13 Feb 2024 19:44:11 +0000
Message-ID: <288642.patch.cabb94db0ec8@nixpkgs.nixlore.dev>
In-Reply-To: <288642@nixpkgs.nixlore.dev>
References: <288642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288642/commits/cabb94db0ec8408dd42c686bf98307ab62afc8d6
X-GitHub-Login: nagisa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/monitoring/grafana/plugins/plugins.nix |  1 +
 .../plugins/volkovlabs-echarts-panel/default.nix    | 13 +++++++++++++
 2 files changed, 14 insertions(+)
 create mode 100644 pkgs/servers/monitoring/grafana/plugins/volkovlabs-echarts-panel/default.nix

diff --git a/pkgs/servers/monitoring/grafana/plugins/plugins.nix b/pkgs/servers/monitoring/grafana/plugins/plugins.nix
index 65c037e0c8e5..6d8c2b2bc0d1 100644
--- a/pkgs/servers/monitoring/grafana/plugins/plugins.nix
+++ b/pkgs/servers/monitoring/grafana/plugins/plugins.nix
@@ -28,4 +28,5 @@
   redis-datasource = callPackage ./redis-datasource { };
   redis-explorer-app = callPackage ./redis-explorer-app { };
   ventura-psychrometric-panel = callPackage ./ventura-psychrometric-panel { };
+  volkovlabs-echarts-panel = callPackage ./volkovlabs-echarts-panel { };
 }
diff --git a/pkgs/servers/monitoring/grafana/plugins/volkovlabs-echarts-panel/default.nix b/pkgs/servers/monitoring/grafana/plugins/volkovlabs-echarts-panel/default.nix
new file mode 100644
index 000000000000..ecb8b7f70727
--- /dev/null
+++ b/pkgs/servers/monitoring/grafana/plugins/volkovlabs-echarts-panel/default.nix
@@ -0,0 +1,13 @@
+{ grafanaPlugin, lib }:
+
+grafanaPlugin rec {
+  pname = "volkovlabs-echarts-panel";
+  version = "6.4.1";
+  zipHash = "sha256-RHOfFKplZs0gbD/esvrpXkkPKPfo5R4zjCUJWPpkDNU=";
+  meta = with lib; {
+    description = "The Apache ECharts plugin is a visualization panel for Grafana that allows you to incorporate the popular Apache ECharts library into your Grafana dashboard.";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ nagisa ];
+    platforms = platforms.unix;
+  };
+}
