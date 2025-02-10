From: "Artem Stasyuk" <artemstasyuk.lis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grafanaPlugins.victorialogs-datasource: init at 0.14.3
Date: Mon, 10 Feb 2025 18:29:54 +0000
Message-ID: <380964.patch.f0f97af06ee3@nixpkgs.nixlore.dev>
In-Reply-To: <380964@nixpkgs.nixlore.dev>
References: <380964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380964/commits/f0f97af06ee334829dc766d7cca75f7eed526ad4
X-GitHub-Login: artemstasyuk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/monitoring/grafana/plugins/plugins.nix |  1 +
 .../plugins/victorialogs-grafana/default.nix        | 13 +++++++++++++
 2 files changed, 14 insertions(+)
 create mode 100644 pkgs/servers/monitoring/grafana/plugins/victorialogs-grafana/default.nix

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
diff --git a/pkgs/servers/monitoring/grafana/plugins/victorialogs-grafana/default.nix b/pkgs/servers/monitoring/grafana/plugins/victorialogs-grafana/default.nix
new file mode 100644
index 000000000000..2ec30797a08d
--- /dev/null
+++ b/pkgs/servers/monitoring/grafana/plugins/victorialogs-grafana/default.nix
@@ -0,0 +1,13 @@
+{ grafanaPlugin, lib }:
+
+ grafanaPlugin rec {
+   pname = "victorialogs-datasource";
+   version = "0.14.3";
+   zipHash = "sha256-sVHLmN/smfVV02h3Vy+VoHXYR+pqQ/yyGxhQrbtdRQA=";
+   meta = with lib; {
+     description = "Connect Grafana to VictoriaLogs";
+     license = licenses.asl20;
+     maintainers = with maintainers; [ lis ];
+     platforms = platforms.unix;
+   };
+ }
