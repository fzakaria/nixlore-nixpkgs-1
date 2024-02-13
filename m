From: "Simonas Kazlauskas" <git@kazlauskas.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/22] grafanaPlugins.ventura-psychrometric-panel: init at 4.5.1
Date: Tue, 13 Feb 2024 19:44:10 +0000
Message-ID: <288642.patch.71ebf0afd5e6@nixpkgs.nixlore.dev>
In-Reply-To: <288642@nixpkgs.nixlore.dev>
References: <288642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288642/commits/71ebf0afd5e60bf1923cd2b0b48a70ccf2a95789
X-GitHub-Login: nagisa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../monitoring/grafana/plugins/plugins.nix     |  1 +
 .../ventura-psychrometric-panel/default.nix    | 18 ++++++++++++++++++
 2 files changed, 19 insertions(+)
 create mode 100644 pkgs/servers/monitoring/grafana/plugins/ventura-psychrometric-panel/default.nix

diff --git a/pkgs/servers/monitoring/grafana/plugins/plugins.nix b/pkgs/servers/monitoring/grafana/plugins/plugins.nix
index cd33e70b6387..65c037e0c8e5 100644
--- a/pkgs/servers/monitoring/grafana/plugins/plugins.nix
+++ b/pkgs/servers/monitoring/grafana/plugins/plugins.nix
@@ -27,4 +27,5 @@
   redis-app = callPackage ./redis-app { };
   redis-datasource = callPackage ./redis-datasource { };
   redis-explorer-app = callPackage ./redis-explorer-app { };
+  ventura-psychrometric-panel = callPackage ./ventura-psychrometric-panel { };
 }
diff --git a/pkgs/servers/monitoring/grafana/plugins/ventura-psychrometric-panel/default.nix b/pkgs/servers/monitoring/grafana/plugins/ventura-psychrometric-panel/default.nix
new file mode 100644
index 000000000000..0b500e632039
--- /dev/null
+++ b/pkgs/servers/monitoring/grafana/plugins/ventura-psychrometric-panel/default.nix
@@ -0,0 +1,18 @@
+{ grafanaPlugin, lib }:
+
+grafanaPlugin rec {
+  pname = "ventura-psychrometric-panel";
+  version = "4.5.1";
+  zipHash = "sha256-Y/Eh3eWZkPS8Q1eha7sEJ3wTMI7QxOr7MEbPc25fnGg=";
+  meta = with lib; {
+    description = "Grafana plugin to display air conditions on a psychrometric chart.";
+    license = licenses.bsd3 // {
+      spdxId = "BSD-3-Clause-LBNL";
+      url = "https://spdx.org/licenses/BSD-3-Clause-LBNL.html";
+      fullName = "Lawrence Berkeley National Labs BSD variant license";
+      shortName = "lbnl-bsd3";
+    };
+    maintainers = with maintainers; [ nagisa ];
+    platforms = platforms.unix;
+  };
+}
