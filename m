From: "Adam Price" <adamprice56@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zabbix: 6.0 -> 7.0
Date: Wed, 05 Jun 2024 13:53:10 +0000
Message-ID: <317463.patch.256339c08b59@nixpkgs.nixlore.dev>
In-Reply-To: <317463@nixpkgs.nixlore.dev>
References: <317463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317463/commits/256339c08b592b2e7d0d239e0a5a8edfcd12829d
X-GitHub-Login: adamprice56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Added Zabbix v70 definition in versions.nix
- Added zabbix70 definition to all-packages.nix
- Pointed zabbix package to zabbix70
---
 pkgs/servers/monitoring/zabbix/versions.nix | 6 ++++++
 pkgs/top-level/all-packages.nix             | 3 ++-
 2 files changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/monitoring/zabbix/versions.nix b/pkgs/servers/monitoring/zabbix/versions.nix
index 6fe89a17c357..9b24e924e6c3 100644
--- a/pkgs/servers/monitoring/zabbix/versions.nix
+++ b/pkgs/servers/monitoring/zabbix/versions.nix
@@ -1,4 +1,10 @@
 generic: {
+  v70 = generic {
+    version = "7.0.0";
+    hash = "sha256-UgZBSDIj9oDvbmhShLVWujSkltiGo43DvKCFzeIQMbE=";
+    vendorHash = null;
+  };
+
   v60 = generic {
     version = "6.0.26";
     hash = "sha256-MIOKe5hqfDecB1oWZKzbFmJCsQLuAGtp21l2WxxVG+g=";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b9f0fb9cc21a..30b8a97fc729 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -26736,10 +26736,11 @@ with pkgs;
     server = server-pgsql;
   };
 
+  zabbix70 = recurseIntoAttrs (zabbixFor "v70");
   zabbix60 = recurseIntoAttrs (zabbixFor "v60");
   zabbix50 = recurseIntoAttrs (zabbixFor "v50");
 
-  zabbix = zabbix60;
+  zabbix = zabbix70;
 
   zipkin = callPackage ../servers/monitoring/zipkin { };
 
