From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] zabbix.proxy-{pgsql,mysql}: Fix cross
Date: Fri, 17 Jan 2025 19:03:49 +0000
Message-ID: <374611.patch.f1b5c37655f3@nixpkgs.nixlore.dev>
In-Reply-To: <374611@nixpkgs.nixlore.dev>
References: <374611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374611/commits/f1b5c37655f3d1f73dc4d18e790cba2f950afd2d
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/monitoring/zabbix/proxy.nix | 22 ++++++++++++++++++++--
 1 file changed, 20 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/monitoring/zabbix/proxy.nix b/pkgs/servers/monitoring/zabbix/proxy.nix
index c0ac7d46628b..7d4efa70c1a0 100644
--- a/pkgs/servers/monitoring/zabbix/proxy.nix
+++ b/pkgs/servers/monitoring/zabbix/proxy.nix
@@ -8,6 +8,7 @@
   openssl,
   pcre,
   zlib,
+  buildPackages,
   odbcSupport ? true,
   unixODBC,
   snmpSupport ? stdenv.buildPlatform == stdenv.hostPlatform,
@@ -29,6 +30,23 @@ assert sqliteSupport -> !mysqlSupport && !postgresqlSupport;
 
 let
   inherit (lib) optional optionalString;
+
+  fake_pg_config = buildPackages.writeShellScript "pg_config" ''
+    if [[ "$1" == "--version" ]]; then
+      $PKG_CONFIG libpq --modversion
+    else
+      $PKG_CONFIG libpq --variable="''${1//--/}"
+    fi
+  '';
+
+  fake_mysql_config = buildPackages.writeShellScript "mysql_config" ''
+    if [[ "$1" == "--version" ]]; then
+      $PKG_CONFIG mysqlclient --modversion
+    else
+      $PKG_CONFIG mysqlclient $@
+    fi
+  '';
+
 in
 import ./versions.nix (
   { version, hash, ... }:
@@ -71,8 +89,8 @@ import ./versions.nix (
       ++ optional snmpSupport "--with-net-snmp"
       ++ optional sqliteSupport "--with-sqlite3=${sqlite.dev}"
       ++ optional sshSupport "--with-ssh2=${libssh2.dev}"
-      ++ optional mysqlSupport "--with-mysql"
-      ++ optional postgresqlSupport "--with-postgresql";
+      ++ optional mysqlSupport "--with-mysql=${fake_mysql_config}"
+      ++ optional postgresqlSupport "--with-postgresql=${fake_pg_config}";
 
     prePatch = ''
       find database -name data.sql -exec sed -i 's|/usr/bin/||g' {} +
