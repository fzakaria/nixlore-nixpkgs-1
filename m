From: "Simonas Kazlauskas" <git@kazlauskas.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/22] grafanaPlugins.grafana-opensearch-datasource: init at 2.19.0
Date: Tue, 13 Feb 2024 19:44:06 +0000
Message-ID: <288642.patch.0ab0fe0fc70e@nixpkgs.nixlore.dev>
In-Reply-To: <288642@nixpkgs.nixlore.dev>
References: <288642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288642/commits/0ab0fe0fc70e9a931bc7acbed4a0b6718d040900
X-GitHub-Login: nagisa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../grafana-opensearch-datasource/default.nix  | 18 ++++++++++++++++++
 .../monitoring/grafana/plugins/plugins.nix     |  1 +
 2 files changed, 19 insertions(+)
 create mode 100644 pkgs/servers/monitoring/grafana/plugins/grafana-opensearch-datasource/default.nix

diff --git a/pkgs/servers/monitoring/grafana/plugins/grafana-opensearch-datasource/default.nix b/pkgs/servers/monitoring/grafana/plugins/grafana-opensearch-datasource/default.nix
new file mode 100644
index 000000000000..3a5955efcb4c
--- /dev/null
+++ b/pkgs/servers/monitoring/grafana/plugins/grafana-opensearch-datasource/default.nix
@@ -0,0 +1,18 @@
+{ grafanaPlugin, lib }:
+
+grafanaPlugin rec {
+  pname = "grafana-opensearch-datasource";
+  version = "2.19.0";
+  zipHash = {
+    x86_64-linux = "sha256-jTeiIbaM2wPBTxFyXPQhBXxxzgRZbaXkqeN9+tHgWPc=";
+    aarch64-linux = "sha256-8ti5CibWbycAO9o3Wse/CuE07JjwV1Quhy/Vm6BDmyM=";
+    x86_64-darwin = "sha256-6rqdTsYcqjqcXtM20ekJguT42w5dr4EUHvNuRDIU6k0=";
+    aarch64-darwin = "sha256-Z4ISwwkFJXXdVcLOspAK8euI4yor4Ii08K7zZffY9tM=";
+  };
+  meta = with lib; {
+    description = "The Grafana JSON Datasource plugin empowers you to seamlessly integrate JSON data into Grafana.";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ nagisa ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/servers/monitoring/grafana/plugins/plugins.nix b/pkgs/servers/monitoring/grafana/plugins/plugins.nix
index 1c7f04502fe7..0da18cf81461 100644
--- a/pkgs/servers/monitoring/grafana/plugins/plugins.nix
+++ b/pkgs/servers/monitoring/grafana/plugins/plugins.nix
@@ -16,6 +16,7 @@
   grafana-googlesheets-datasource = callPackage ./grafana-googlesheets-datasource { };
   grafana-mqtt-datasource = callPackage ./grafana-mqtt-datasource { };
   grafana-oncall-app = callPackage ./grafana-oncall-app { };
+  grafana-opensearch-datasource = callPackage ./grafana-opensearch-datasource { };
   grafana-piechart-panel = callPackage ./grafana-piechart-panel { };
   grafana-polystat-panel = callPackage ./grafana-polystat-panel { };
   grafana-worldmap-panel = callPackage ./grafana-worldmap-panel { };
