From: "jonboh" <jon.bosque.hernando@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grafana-logs-drilldown: init at 1.0.10
Date: Sat, 19 Apr 2025 23:12:16 +0000
Message-ID: <400195.patch.a8f4d8ecf4f9@nixpkgs.nixlore.dev>
In-Reply-To: <400195@nixpkgs.nixlore.dev>
References: <400195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400195/commits/a8f4d8ecf4f949d1f1366157aa04cc1d83f00748
X-GitHub-Login: jonboh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../grafana-logs-drilldown/default.nix        | 32 +++++++++++++++++++
 .../monitoring/grafana/plugins/plugins.nix    |  1 +
 2 files changed, 33 insertions(+)
 create mode 100644 pkgs/servers/monitoring/grafana/plugins/grafana-logs-drilldown/default.nix

diff --git a/pkgs/servers/monitoring/grafana/plugins/grafana-logs-drilldown/default.nix b/pkgs/servers/monitoring/grafana/plugins/grafana-logs-drilldown/default.nix
new file mode 100644
index 000000000000..56e2b81968c4
--- /dev/null
+++ b/pkgs/servers/monitoring/grafana/plugins/grafana-logs-drilldown/default.nix
@@ -0,0 +1,32 @@
+{
+  grafanaPlugin,
+  fetchurl,
+  lib,
+}:
+let
+  zipHash = "sha256-1+5xil0XmcLCDKpObuxpnoMnQZaT1I62zL6xatlyKc4=";
+in
+(grafanaPlugin {
+  pname = "grafana-logs-drilldown";
+  version = "1.0.10";
+  inherit zipHash;
+  meta = with lib; {
+    description = "Loki log exploration app.";
+    license = licenses.agpl3Only;
+    maintainers = [ lib.maintainers.jonboh ];
+    platforms = platforms.unix;
+  };
+}).overrideAttrs
+  (
+    prev: final:
+    let
+      pluginName = "grafana-lokiexplore-app";
+    in
+    {
+      src = fetchurl {
+        name = "${pluginName}-${prev.version}.zip";
+        hash = zipHash;
+        url = "https://grafana.com/api/plugins/${pluginName}/versions/${prev.version}/download";
+      };
+    }
+  )
diff --git a/pkgs/servers/monitoring/grafana/plugins/plugins.nix b/pkgs/servers/monitoring/grafana/plugins/plugins.nix
index dd1eb386cbcf..0299d82a514e 100644
--- a/pkgs/servers/monitoring/grafana/plugins/plugins.nix
+++ b/pkgs/servers/monitoring/grafana/plugins/plugins.nix
@@ -14,6 +14,7 @@
   grafana-discourse-datasource = callPackage ./grafana-discourse-datasource { };
   grafana-github-datasource = callPackage ./grafana-github-datasource { };
   grafana-googlesheets-datasource = callPackage ./grafana-googlesheets-datasource { };
+  grafana-logs-drilldown = callPackage ./grafana-logs-drilldown { };
   grafana-mqtt-datasource = callPackage ./grafana-mqtt-datasource { };
   grafana-oncall-app = callPackage ./grafana-oncall-app { };
   grafana-opensearch-datasource = callPackage ./grafana-opensearch-datasource { };
