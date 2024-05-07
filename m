From: "Alex Martens" <alex@thinglab.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grafanaPlugins.yesoreyeram-infinity-datasource: init at 2.8.0
Date: Tue, 07 May 2024 00:13:40 +0000
Message-ID: <309670.patch.42b4b9932587@nixpkgs.nixlore.dev>
In-Reply-To: <309670@nixpkgs.nixlore.dev>
References: <309670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309670/commits/42b4b99325874ceaeff5a3b5cbfd8792a4fc31fb
X-GitHub-Login: newAM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../monitoring/grafana/plugins/plugins.nix    |  1 +
 .../default.nix                               | 19 +++++++++++++++++++
 2 files changed, 20 insertions(+)
 create mode 100644 pkgs/servers/monitoring/grafana/plugins/yesoreyeram-infinity-datasource/default.nix

diff --git a/pkgs/servers/monitoring/grafana/plugins/plugins.nix b/pkgs/servers/monitoring/grafana/plugins/plugins.nix
index bd1e775243f7..28f4f1ca33ef 100644
--- a/pkgs/servers/monitoring/grafana/plugins/plugins.nix
+++ b/pkgs/servers/monitoring/grafana/plugins/plugins.nix
@@ -15,4 +15,5 @@
   redis-app = callPackage ./redis-app { };
   redis-datasource = callPackage ./redis-datasource { };
   redis-explorer-app = callPackage ./redis-explorer-app { };
+  yesoreyeram-infinity-datasource = callPackage ./yesoreyeram-infinity-datasource { };
 }
diff --git a/pkgs/servers/monitoring/grafana/plugins/yesoreyeram-infinity-datasource/default.nix b/pkgs/servers/monitoring/grafana/plugins/yesoreyeram-infinity-datasource/default.nix
new file mode 100644
index 000000000000..b2917809ebe9
--- /dev/null
+++ b/pkgs/servers/monitoring/grafana/plugins/yesoreyeram-infinity-datasource/default.nix
@@ -0,0 +1,19 @@
+
+{ grafanaPlugin, lib }:
+
+grafanaPlugin {
+  pname = "yesoreyeram-infinity-datasource";
+  version = "2.8.0";
+  zipHash = {
+    x86_64-linux = "sha256-xVn7YRHpu6jy7AC/1fdpnbElwdwZhbUc2dVoWEU9Hu8=";
+    aarch64-linux = "sha256-cqSPgR2g8M1kCVNpAozBap1yuSpoDLbCxhDJGNMWPp4=";
+    x86_64-darwin = "sha256-3IUa6x1RsoapVBZ6ECSuhbSUoKuVlgojX2g05H4/sxk=";
+    aarch64-darwin = "sha256-d4Boud28ZgBkKZfKMB1hgWTG0iJijqsfuMJI09wnNFY=";
+  };
+  meta = with lib; {
+    description = "CSV, JSON, GraphQL, XML and HTML datasource for grafana";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ newam pamplemousse ];
+    platforms = platforms.unix;
+  };
+}
