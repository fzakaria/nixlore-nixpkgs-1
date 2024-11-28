From: "Lukas Mertens" <git@lukas-mertens.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grafanaPlugins.grafana-github-datasource: init at 1.9.2
Date: Thu, 28 Nov 2024 18:04:23 +0000
Message-ID: <359906.patch.6d62e2155f81@nixpkgs.nixlore.dev>
In-Reply-To: <359906@nixpkgs.nixlore.dev>
References: <359906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359906/commits/6d62e2155f81b9f31f83fdf884fef1b934f95258
X-GitHub-Login: lukas-mertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../grafana-github-datasource/default.nix     | 19 +++++++++++++++++++
 .../monitoring/grafana/plugins/plugins.nix    |  1 +
 2 files changed, 20 insertions(+)
 create mode 100644 pkgs/servers/monitoring/grafana/plugins/grafana-github-datasource/default.nix

diff --git a/pkgs/servers/monitoring/grafana/plugins/grafana-github-datasource/default.nix b/pkgs/servers/monitoring/grafana/plugins/grafana-github-datasource/default.nix
new file mode 100644
index 000000000000..c30fa99fb65f
--- /dev/null
+++ b/pkgs/servers/monitoring/grafana/plugins/grafana-github-datasource/default.nix
@@ -0,0 +1,19 @@
+{ grafanaPlugin, lib }:
+
+grafanaPlugin rec {
+  pname = "grafana-github-datasource";
+  version = "1.9.2";
+  zipHash = {
+    x86_64-linux = "sha256-gh+vdZ8vkG/0OosqJSoh54Gi3JQGGm7YF0YgQCXr0LY=";
+    aarch64-linux = "sha256-OEDT5N/AyL3xocl1nesV9hCcfA/a8XBPBoaOH4UTo+M=";
+    x86_64-darwin = "sha256-5WrWvZriXjQIId52Y6THAVg7RfQFl1CT5qhKr/m0vVk=";
+    aarch64-darwin = "sha256-sGkuQ91yOGRV3vbvpb4jYg3Orb7XznPPC+Ai7rjogMs=";
+  };
+  meta = with lib; {
+    description = "The GitHub data source lets you visualize GitHub data in Grafana dashboards.";
+    license = licenses.asl20;
+    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
+    maintainers = with maintainers; [ lukas-mertens ];
+    platforms = attrNames zipHash;
+  };
+}
diff --git a/pkgs/servers/monitoring/grafana/plugins/plugins.nix b/pkgs/servers/monitoring/grafana/plugins/plugins.nix
index bd1e775243f7..11991e252f5d 100644
--- a/pkgs/servers/monitoring/grafana/plugins/plugins.nix
+++ b/pkgs/servers/monitoring/grafana/plugins/plugins.nix
@@ -8,6 +8,7 @@
   grafadruid-druid-datasource = callPackage ./grafadruid-druid-datasource { };
   grafana-clickhouse-datasource = callPackage ./grafana-clickhouse-datasource { };
   grafana-clock-panel = callPackage ./grafana-clock-panel { };
+  grafana-github-datasource = callPackage ./grafana-github-datasource { };
   grafana-oncall-app = callPackage ./grafana-oncall-app { };
   grafana-piechart-panel = callPackage ./grafana-piechart-panel { };
   grafana-polystat-panel = callPackage ./grafana-polystat-panel { };
