From: "Artem Stasyuk" <artemstasyuk.lis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] grafanaPlugins.victorialogs-datasource: init at 0.14.3
Date: Mon, 10 Feb 2025 16:54:38 +0000
Message-ID: <380937.patch.e3a3fd6f4849@nixpkgs.nixlore.dev>
In-Reply-To: <380937@nixpkgs.nixlore.dev>
References: <380937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380937/commits/e3a3fd6f4849e1aea2247010e0e5ff07afebfb1d
X-GitHub-Login: artemstasyuk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../servers/monitoring/grafana/plugins/plugins.nix |  1 +
 .../plugins/victorialogs-datasource/default.nix    | 14 ++++++++++++++
 2 files changed, 15 insertions(+)
 create mode 100644 pkgs/servers/monitoring/grafana/plugins/victorialogs-datasource/default.nix

diff --git a/pkgs/servers/monitoring/grafana/plugins/plugins.nix b/pkgs/servers/monitoring/grafana/plugins/plugins.nix
index 0a14dfab1559..fef588cfd3f3 100644
--- a/pkgs/servers/monitoring/grafana/plugins/plugins.nix
+++ b/pkgs/servers/monitoring/grafana/plugins/plugins.nix
@@ -28,6 +28,7 @@
   redis-datasource = callPackage ./redis-datasource { };
   redis-explorer-app = callPackage ./redis-explorer-app { };
   ventura-psychrometric-panel = callPackage ./ventura-psychrometric-panel { };
+  victorialogs-datasource = callPackage ./victorialogs-datasource { };
   volkovlabs-echarts-panel = callPackage ./volkovlabs-echarts-panel { };
   volkovlabs-form-panel = callPackage ./volkovlabs-form-panel { };
   volkovlabs-rss-datasource = callPackage ./volkovlabs-rss-datasource { };
diff --git a/pkgs/servers/monitoring/grafana/plugins/victorialogs-datasource/default.nix b/pkgs/servers/monitoring/grafana/plugins/victorialogs-datasource/default.nix
new file mode 100644
index 000000000000..363741324ccb
--- /dev/null
+++ b/pkgs/servers/monitoring/grafana/plugins/victorialogs-datasource/default.nix
@@ -0,0 +1,14 @@
+{ grafanaPlugin, lib }:
+
+grafanaPlugin rec {
+  pname = "victorialogs-datasource";
+  version = "0.14.3";
+  zipHash = "sha256-sVHLmN/smfVV02h3Vy+VoHXYR+pqQ/yyGxhQrbtdRQA=";
+  meta = with lib; {
+    description = "Connect Grafana to VictoriaLogs";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ lis ];
+    platforms = platforms.unix;
+  };
+}
+
