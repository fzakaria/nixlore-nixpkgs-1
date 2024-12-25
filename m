From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 083/100] grafanaPlugins.grafana-exploretraces-app: init at 1.1.1
Date: Wed, 25 Dec 2024 02:05:37 +0000
Message-ID: <368048.patch.2cd61718e819@nixpkgs.nixlore.dev>
In-Reply-To: <368048@nixpkgs.nixlore.dev>
References: <368048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368048/commits/2cd61718e8190b700ead8351582795029d3abe34
X-GitHub-Login: geodic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/grafana/traces-drilldown
---
 .../plugins/grafana-exploretraces-app/default.nix   | 13 +++++++++++++
 pkgs/servers/monitoring/grafana/plugins/plugins.nix |  1 +
 2 files changed, 14 insertions(+)
 create mode 100644 pkgs/servers/monitoring/grafana/plugins/grafana-exploretraces-app/default.nix

diff --git a/pkgs/servers/monitoring/grafana/plugins/grafana-exploretraces-app/default.nix b/pkgs/servers/monitoring/grafana/plugins/grafana-exploretraces-app/default.nix
new file mode 100644
index 000000000000..3e57035a9946
--- /dev/null
+++ b/pkgs/servers/monitoring/grafana/plugins/grafana-exploretraces-app/default.nix
@@ -0,0 +1,13 @@
+{ grafanaPlugin, lib }:
+
+grafanaPlugin {
+  pname = "grafana-exploretraces-app";
+  version = "1.1.1";
+  zipHash = "sha256-vzLZvBxFF9TQBWvuAUrfWROIerOqPPjs/OKUyX1dBac=";
+  meta = with lib; {
+    description = "Opinionated traces app.";
+    license = licenses.agpl3Only;
+    teams = [ lib.teams.fslabs ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/servers/monitoring/grafana/plugins/plugins.nix b/pkgs/servers/monitoring/grafana/plugins/plugins.nix
index 3b20f29f2be9..97f83fcb35d6 100644
--- a/pkgs/servers/monitoring/grafana/plugins/plugins.nix
+++ b/pkgs/servers/monitoring/grafana/plugins/plugins.nix
@@ -12,6 +12,7 @@
   grafana-clickhouse-datasource = callPackage ./grafana-clickhouse-datasource { };
   grafana-clock-panel = callPackage ./grafana-clock-panel { };
   grafana-discourse-datasource = callPackage ./grafana-discourse-datasource { };
+  grafana-exploretraces-app = callPackage ./grafana-exploretraces-app { };
   grafana-github-datasource = callPackage ./grafana-github-datasource { };
   grafana-googlesheets-datasource = callPackage ./grafana-googlesheets-datasource { };
   grafana-lokiexplore-app = callPackage ./grafana-lokiexplore-app { };
