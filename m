From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.psycopg2{,cffi}: use libpq instead of postgresql
Date: Sat, 22 Feb 2025 20:11:10 +0000
Message-ID: <384324.patch.c8eb80c5c613@nixpkgs.nixlore.dev>
In-Reply-To: <384324@nixpkgs.nixlore.dev>
References: <384324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384324/commits/c8eb80c5c6133383b57dab99725ba3280302f789
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We don't need the whole server to link against. We still use it in the
checkPhase do run tests against, but this will later be replaced by a
test-only derivation of the server.
---
 pkgs/development/python-modules/psycopg2/default.nix | 12 ++++++++----
 .../python-modules/psycopg2cffi/default.nix          |  7 ++++++-
 2 files changed, 14 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/psycopg2/default.nix b/pkgs/development/python-modules/psycopg2/default.nix
index 5b8501a29cdb..4ffb1ab4b9cf 100644
--- a/pkgs/development/python-modules/psycopg2/default.nix
+++ b/pkgs/development/python-modules/psycopg2/default.nix
@@ -5,6 +5,7 @@
   pythonOlder,
   isPyPy,
   fetchPypi,
+  libpq,
   postgresql,
   postgresqlTestHook,
   openssl,
@@ -37,7 +38,7 @@ buildPythonPackage rec {
     # some linker flags are added but the linker ignores them because they're incompatible
     # https://github.com/psycopg/psycopg2/blob/89005ac5b849c6428c05660b23c5a266c96e677d/setup.py
     substituteInPlace setup.py \
-      --replace-fail "self.pg_config_exe = self.build_ext.pg_config" 'self.pg_config_exe = "${lib.getDev buildPackages.postgresql}/bin/pg_config"'
+      --replace-fail "self.pg_config_exe = self.build_ext.pg_config" 'self.pg_config_exe = "${lib.getDev buildPackages.libpq}/bin/pg_config"'
   '';
 
   nativeBuildInputs = [
@@ -45,7 +46,7 @@ buildPythonPackage rec {
     sphinx-better-theme
   ];
 
-  buildInputs = [ postgresql ] ++ lib.optionals stdenv.hostPlatform.isDarwin [ openssl ];
+  buildInputs = [ libpq ] ++ lib.optionals stdenv.hostPlatform.isDarwin [ openssl ];
 
   sphinxRoot = "doc/src";
 
@@ -53,7 +54,10 @@ buildPythonPackage rec {
   #   current transaction is aborted, commands ignored until end of transaction block
   doCheck = false;
 
-  nativeCheckInputs = [ postgresqlTestHook ];
+  nativeCheckInputs = [
+    postgresql
+    postgresqlTestHook
+  ];
 
   env = {
     PGDATABASE = "psycopg2_test";
@@ -62,7 +66,7 @@ buildPythonPackage rec {
   pythonImportsCheck = [ "psycopg2" ];
 
   disallowedReferences = lib.optionals (stdenv.buildPlatform != stdenv.hostPlatform) [
-    buildPackages.postgresql
+    buildPackages.libpq
   ];
 
   meta = with lib; {
diff --git a/pkgs/development/python-modules/psycopg2cffi/default.nix b/pkgs/development/python-modules/psycopg2cffi/default.nix
index f2954a44d301..c787f7cb3bc1 100644
--- a/pkgs/development/python-modules/psycopg2cffi/default.nix
+++ b/pkgs/development/python-modules/psycopg2cffi/default.nix
@@ -3,6 +3,7 @@
   cffi,
   fetchFromGitHub,
   lib,
+  libpq,
   postgresql,
   postgresqlTestHook,
   pytestCheckHook,
@@ -29,8 +30,11 @@ buildPythonPackage rec {
       --replace-fail "sysconfig.get_python_inc()" "sysconfig.get_path('include')"
   '';
 
+  buildInputs = [ libpq ];
+  # To find pg_config
+  nativeBuildInputs = [ libpq ];
+
   build-system = [
-    postgresql
     setuptools
   ];
 
@@ -43,6 +47,7 @@ buildPythonPackage rec {
   doCheck = !stdenv.hostPlatform.isDarwin;
 
   nativeCheckInputs = [
+    postgresql
     postgresqlTestHook
     pytestCheckHook
   ];
