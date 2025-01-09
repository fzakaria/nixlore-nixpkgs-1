From: "Brett Bethke" <10068296+bb4242@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zabbix: add Zabbix 7.2 version
Date: Thu, 09 Jan 2025 02:33:24 +0000
Message-ID: <372271.patch.1c05d6e99aea@nixpkgs.nixlore.dev>
In-Reply-To: <372271@nixpkgs.nixlore.dev>
References: <372271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372271/commits/1c05d6e99aea9a050ded80d1e58fd62e5ec8d1fc
X-GitHub-Login: bb4242
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/monitoring/zabbix/versions.nix | 5 +++++
 pkgs/top-level/all-packages.nix             | 1 +
 2 files changed, 6 insertions(+)

diff --git a/pkgs/servers/monitoring/zabbix/versions.nix b/pkgs/servers/monitoring/zabbix/versions.nix
index 3d4f6d1fa7e3..ede7c3ec9970 100644
--- a/pkgs/servers/monitoring/zabbix/versions.nix
+++ b/pkgs/servers/monitoring/zabbix/versions.nix
@@ -1,4 +1,9 @@
 generic: {
+  v72 = generic {
+    version = "7.2.5";
+    hash = "sha256-DQGzk90isqYLNvs3qY/PEIHGg62Ygyot3YeUOhIAg54=";
+    vendorHash = null;
+  };
   v70 = generic {
     version = "7.0.7";
     hash = "sha256-GZv0OAXCkiVl1yhhFuH1fv/qormFwa/IK/urHmp1RIM=";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index cd1a3db79f56..3af52836f9da 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11997,6 +11997,7 @@ with pkgs;
     server = server-pgsql;
   };
 
+  zabbix72 = recurseIntoAttrs (zabbixFor "v72");
   zabbix70 = recurseIntoAttrs (zabbixFor "v70");
   zabbix60 = recurseIntoAttrs (zabbixFor "v60");
   zabbix64 = recurseIntoAttrs (zabbixFor "v64");
