From: "Carl Hjerpe" <git@hjerpe.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/23] postgresql: pgsodium self registers shared_preload_libraries
Date: Tue, 13 Aug 2024 11:39:17 +0000
Message-ID: <334365.patch.c864e07dfe80@nixpkgs.nixlore.dev>
In-Reply-To: <334365@nixpkgs.nixlore.dev>
References: <334365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334365/commits/c864e07dfe80cb0763e07ed7f14ac2468b5e695d
X-GitHub-Login: Lillecarl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sql/postgresql/ext/pgsodium.nix | 52 +++++++++++---------
 1 file changed, 28 insertions(+), 24 deletions(-)

diff --git a/pkgs/servers/sql/postgresql/ext/pgsodium.nix b/pkgs/servers/sql/postgresql/ext/pgsodium.nix
index e61a2d9332cc..c672e6a49447 100644
--- a/pkgs/servers/sql/postgresql/ext/pgsodium.nix
+++ b/pkgs/servers/sql/postgresql/ext/pgsodium.nix
@@ -35,31 +35,35 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
-  passthru.tests.extension = stdenv.mkDerivation {
-    name = "pgsodium-test";
-    dontUnpack = true;
-    doCheck = true;
-    nativeCheckInputs = [ postgresqlTestHook (postgresql.withPackages (_: [ finalAttrs.finalPackage ])) ];
-    failureHook = "postgresqlStop";
-    postgresqlTestUserOptions = "LOGIN SUPERUSER";
-    postgresqlExtraSettings = ''
-      shared_preload_libraries=pgsodium
-    '';
-    passAsFile = [ "sql" ];
-    sql = ''
-      CREATE EXTENSION pgsodium;
+  passthru = {
+    shared_preload_library = "pgsodium";
 
-      SELECT pgsodium.version();
-      SELECT pgsodium.crypto_auth_keygen();
-      SELECT pgsodium.randombytes_random() FROM generate_series(0, 5);
-      SELECT * FROM pgsodium.crypto_box_new_keypair();
-    '';
-    checkPhase = ''
-      runHook preCheck
-      psql -a -v ON_ERROR_STOP=1 -f $sqlPath
-      runHook postCheck
-    '';
-    installPhase = "touch $out";
+    tests.extension = stdenv.mkDerivation {
+      name = "pgsodium-test";
+      dontUnpack = true;
+      doCheck = true;
+      nativeCheckInputs = [ postgresqlTestHook (postgresql.withPackages (_: [ finalAttrs.finalPackage ])) ];
+      failureHook = "postgresqlStop";
+      postgresqlTestUserOptions = "LOGIN SUPERUSER";
+      postgresqlExtraSettings = ''
+        shared_preload_libraries=pgsodium
+      '';
+      passAsFile = [ "sql" ];
+      sql = ''
+        CREATE EXTENSION pgsodium;
+
+        SELECT pgsodium.version();
+        SELECT pgsodium.crypto_auth_keygen();
+        SELECT pgsodium.randombytes_random() FROM generate_series(0, 5);
+        SELECT * FROM pgsodium.crypto_box_new_keypair();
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
