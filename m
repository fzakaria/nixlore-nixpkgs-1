From: "Dee Anzorge" <d.anzorge@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] postgresqlPackages.rum: 1.3.13 -> 1.3.14
Date: Sun, 13 Oct 2024 22:01:05 +0000
Message-ID: <348364.patch.ed1c5625be38@nixpkgs.nixlore.dev>
In-Reply-To: <348364@nixpkgs.nixlore.dev>
References: <348364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348364/commits/ed1c5625be38bd2e3f85c2913874a271b467631b
X-GitHub-Login: DeeUnderscore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also add a simple smoke test.

Changes: https://github.com/postgrespro/rum/releases/tag/1.3.14
---
 pkgs/servers/sql/postgresql/ext/rum.nix | 46 +++++++++++++++++++++----
 1 file changed, 40 insertions(+), 6 deletions(-)

diff --git a/pkgs/servers/sql/postgresql/ext/rum.nix b/pkgs/servers/sql/postgresql/ext/rum.nix
index 0fb6635529ae..629fddfcbb30 100644
--- a/pkgs/servers/sql/postgresql/ext/rum.nix
+++ b/pkgs/servers/sql/postgresql/ext/rum.nix
@@ -1,14 +1,20 @@
-{ lib, stdenv, fetchFromGitHub, postgresql }:
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  postgresql,
+  postgresqlTestHook,
+}:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "rum";
-  version = "1.3.13";
+  version = "1.3.14";
 
   src = fetchFromGitHub {
     owner = "postgrespro";
     repo = "rum";
-    rev = version;
-    hash = "sha256-yy2xeDnk3fENN+En0st4mv60nZlqPafIzwf68jwJ5fE=";
+    rev = finalAttrs.version;
+    hash = "sha256-VsfpxQqRBu9bIAP+TfMRXd+B3hSjuhU2NsutocNiCt8=";
   };
 
   buildInputs = [ postgresql ];
@@ -21,6 +27,34 @@ stdenv.mkDerivation rec {
     install -D -t $out/share/postgresql/extension *.sql
   '';
 
+  passthru.tests.extension = stdenv.mkDerivation {
+    inherit (finalAttrs) version;
+    pname = "rum-test";
+
+    dontUnpack = true;
+    doCheck = true;
+    nativeCheckInputs = [
+      postgresqlTestHook
+      (postgresql.withPackages (_: [ finalAttrs.finalPackage ]))
+    ];
+    failureHook = "postgresqlStop";
+    postgresqlTestUserOptions = "LOGIN SUPERUSER";
+    passAsFile = [ "sql" ];
+    sql = ''
+      CREATE EXTENSION rum;
+      CREATE TABLE test_table (t text, v tsvector);
+      CREATE INDEX test_table_rumindex ON test_table USING rum (v rum_tsvector_ops);
+    '';
+    checkPhase = ''
+      runHook preCheck
+
+      psql -a -v ON_ERROR_STOP=1 -f $sqlPath
+
+      runHook postCheck
+    '';
+    installPhase = "touch $out";
+  };
+
   meta = with lib; {
     description = "Full text search index method for PostgreSQL";
     homepage = "https://github.com/postgrespro/rum";
@@ -28,4 +62,4 @@ stdenv.mkDerivation rec {
     platforms = postgresql.meta.platforms;
     maintainers = with maintainers; [ DeeUnderscore ];
   };
-}
+})
