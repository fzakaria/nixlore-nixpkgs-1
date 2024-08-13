From: "Carl Hjerpe" <git@hjerpe.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/23] postgresql: pg_squeeze self registers shared_preload_libraries
Date: Tue, 13 Aug 2024 11:39:15 +0000
Message-ID: <334365.patch.0ef2a7c6bbbd@nixpkgs.nixlore.dev>
In-Reply-To: <334365@nixpkgs.nixlore.dev>
References: <334365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334365/commits/0ef2a7c6bbbd8147d2155ac437a51fc5afcfb3a1
X-GitHub-Login: Lillecarl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../servers/sql/postgresql/ext/pg_squeeze.nix | 58 ++++++++++---------
 1 file changed, 31 insertions(+), 27 deletions(-)

diff --git a/pkgs/servers/sql/postgresql/ext/pg_squeeze.nix b/pkgs/servers/sql/postgresql/ext/pg_squeeze.nix
index d91b0fb1c1a5..9f0fa008f59c 100644
--- a/pkgs/servers/sql/postgresql/ext/pg_squeeze.nix
+++ b/pkgs/servers/sql/postgresql/ext/pg_squeeze.nix
@@ -25,35 +25,39 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
-  passthru.tests.extension = stdenv.mkDerivation {
-    name = "pg_squeeze-test";
-    dontUnpack = true;
-    doCheck = true;
-    nativeCheckInputs = [ postgresqlTestHook (postgresql.withPackages (_: [ finalAttrs.finalPackage ])) ];
-    failureHook = "postgresqlStop";
-    postgresqlTestUserOptions = "LOGIN SUPERUSER";
-    postgresqlExtraSettings = ''
-      wal_level = logical
-      shared_preload_libraries = 'pg_squeeze'
-    '';
-    passAsFile = [ "sql" ];
-    sql = ''
-      CREATE EXTENSION pg_squeeze;
+  passthru = {
+    shared_preload_library = "pg_squeeze";
 
-      SELECT squeeze.start_worker();
+    tests.extension = stdenv.mkDerivation {
+      name = "pg_squeeze-test";
+      dontUnpack = true;
+      doCheck = true;
+      nativeCheckInputs = [ postgresqlTestHook (postgresql.withPackages (_: [ finalAttrs.finalPackage ])) ];
+      failureHook = "postgresqlStop";
+      postgresqlTestUserOptions = "LOGIN SUPERUSER";
+      postgresqlExtraSettings = ''
+        wal_level = logical
+        shared_preload_libraries = 'pg_squeeze'
+      '';
+      passAsFile = [ "sql" ];
+      sql = ''
+        CREATE EXTENSION pg_squeeze;
 
-      CREATE TABLE a(i int PRIMARY KEY, j int);
-      INSERT INTO a(i, j) SELECT x, x FROM generate_series(1, 20) AS g(x);
-      INSERT INTO squeeze.tables (tabschema, tabname, schedule)
-      VALUES ('public', 'a', ('{30}', '{22}', NULL, NULL, '{3, 5}'));
-      SELECT squeeze.squeeze_table('public', 'a', NULL, NULL, NULL);
-    '';
-    checkPhase = ''
-      runHook preCheck
-      psql -a -v ON_ERROR_STOP=1 -f $sqlPath
-      runHook postCheck
-    '';
-    installPhase = "touch $out";
+        SELECT squeeze.start_worker();
+
+        CREATE TABLE a(i int PRIMARY KEY, j int);
+        INSERT INTO a(i, j) SELECT x, x FROM generate_series(1, 20) AS g(x);
+        INSERT INTO squeeze.tables (tabschema, tabname, schedule)
+        VALUES ('public', 'a', ('{30}', '{22}', NULL, NULL, '{3, 5}'));
+        SELECT squeeze.squeeze_table('public', 'a', NULL, NULL, NULL);
+      '';
+      checkPhase = ''
+        runHook preCheck
+        psql -a -v ON_ERROR_STOP=1 -f $sqlPath
+        runHook postCheck
+      '';
+      installPhase = "touch $out";
+    };
   };
 
   meta = with lib; {
