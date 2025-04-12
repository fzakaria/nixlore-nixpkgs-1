From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] postgresqlPackages.rum: use postgresqlTestExtension helper
Date: Sat, 12 Apr 2025 20:17:26 +0000
Message-ID: <398205.patch.debf86e09e2a@nixpkgs.nixlore.dev>
In-Reply-To: <398205@nixpkgs.nixlore.dev>
References: <398205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398205/commits/debf86e09e2a8c21a22c189baab94ba514356187
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sql/postgresql/ext/rum.nix | 25 +++----------------------
 1 file changed, 3 insertions(+), 22 deletions(-)

diff --git a/pkgs/servers/sql/postgresql/ext/rum.nix b/pkgs/servers/sql/postgresql/ext/rum.nix
index 1124ab9a445a..d6a11d6cec4a 100644
--- a/pkgs/servers/sql/postgresql/ext/rum.nix
+++ b/pkgs/servers/sql/postgresql/ext/rum.nix
@@ -3,7 +3,7 @@
   lib,
   postgresql,
   postgresqlBuildExtension,
-  postgresqlTestHook,
+  postgresqlTestExtension,
   stdenv,
 }:
 
@@ -20,32 +20,13 @@ postgresqlBuildExtension (finalAttrs: {
 
   makeFlags = [ "USE_PGXS=1" ];
 
-  passthru.tests.extension = stdenv.mkDerivation {
-    inherit (finalAttrs) version;
-    pname = "rum-test";
-
-    dontUnpack = true;
-    doCheck = true;
-    nativeCheckInputs = [
-      postgresqlTestHook
-      (postgresql.withPackages (_: [ finalAttrs.finalPackage ]))
-    ];
-    failureHook = "postgresqlStop";
-    postgresqlTestUserOptions = "LOGIN SUPERUSER";
-    passAsFile = [ "sql" ];
+  passthru.tests.extension = postgresqlTestExtension {
+    inherit (finalAttrs) finalPackage;
     sql = ''
       CREATE EXTENSION rum;
       CREATE TABLE test_table (t text, v tsvector);
       CREATE INDEX test_table_rumindex ON test_table USING rum (v rum_tsvector_ops);
     '';
-    checkPhase = ''
-      runHook preCheck
-
-      psql -a -v ON_ERROR_STOP=1 -f $sqlPath
-
-      runHook postCheck
-    '';
-    installPhase = "touch $out";
   };
 
   meta = {
