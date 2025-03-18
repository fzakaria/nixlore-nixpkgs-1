From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] zabbix50.server: fix the build with GCC14
Date: Tue, 18 Mar 2025 19:02:16 +0000
Message-ID: <391050.patch.0fe9b3909125@nixpkgs.nixlore.dev>
In-Reply-To: <391050@nixpkgs.nixlore.dev>
References: <391050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391050/commits/0fe9b39091252452f1d2160b4b0cc5f56d578f48
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/monitoring/zabbix/server.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/servers/monitoring/zabbix/server.nix b/pkgs/servers/monitoring/zabbix/server.nix
index d3edb9d1b733..c68e1bb44a0e 100644
--- a/pkgs/servers/monitoring/zabbix/server.nix
+++ b/pkgs/servers/monitoring/zabbix/server.nix
@@ -91,6 +91,10 @@ import ./versions.nix (
       ++ optional postgresqlSupport "--with-postgresql"
       ++ optional ipmiSupport "--with-openipmi=${openipmi.dev}";
 
+    env.NIX_CFLAGS_COMPILE = lib.optionalString (
+      lib.versions.major version <= "5"
+    ) "-Wno-error=incompatible-pointer-types";
+
     prePatch = ''
       find database -name data.sql -exec sed -i 's|/usr/bin/||g' {} +
     '';
