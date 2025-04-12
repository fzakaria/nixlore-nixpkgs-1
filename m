From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] postgresqlPackages.citus: move test from VM to postgresqlTestExtension
Date: Sat, 12 Apr 2025 20:17:27 +0000
Message-ID: <398205.patch.6cc89cd16e25@nixpkgs.nixlore.dev>
In-Reply-To: <398205@nixpkgs.nixlore.dev>
References: <398205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398205/commits/6cc89cd16e252f86e35004136f1d963b2dedae7f
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/postgresql/citus.nix          | 73 -----------------------
 nixos/tests/postgresql/default.nix        |  1 -
 pkgs/servers/sql/postgresql/ext/citus.nix | 28 +++++++++
 3 files changed, 28 insertions(+), 74 deletions(-)
 delete mode 100644 nixos/tests/postgresql/citus.nix

diff --git a/nixos/tests/postgresql/citus.nix b/nixos/tests/postgresql/citus.nix
deleted file mode 100644
index 6739b32d5642..000000000000
--- a/nixos/tests/postgresql/citus.nix
+++ /dev/null
@@ -1,73 +0,0 @@
-{
-  pkgs,
-  makeTest,
-  genTests,
-}:
-
-let
-  inherit (pkgs) lib;
-
-  test-sql = pkgs.writeText "postgresql-test" ''
-    CREATE EXTENSION citus;
-
-    CREATE TABLE examples (
-      id bigserial,
-      shard_key int,
-      PRIMARY KEY (id, shard_key)
-    );
-
-    SELECT create_distributed_table('examples', 'shard_key');
-
-    INSERT INTO examples (shard_key) SELECT shard % 10 FROM generate_series(1,1000) shard;
-  '';
-
-  makeTestFor =
-    package:
-    makeTest {
-      name = "citus-${package.name}";
-      meta = with lib.maintainers; {
-        maintainers = [ typetetris ];
-      };
-
-      nodes.machine =
-        { ... }:
-        {
-          services.postgresql = {
-            inherit package;
-            enable = true;
-            enableJIT = lib.hasInfix "-jit-" package.name;
-            extensions =
-              ps: with ps; [
-                citus
-              ];
-            settings = {
-              shared_preload_libraries = "citus";
-            };
-          };
-        };
-
-      testScript = ''
-        def check_count(statement, lines):
-            return 'test $(sudo -u postgres psql postgres -tAc "{}") -eq {}'.format(
-                statement, lines
-            )
-
-
-        machine.start()
-        machine.wait_for_unit("postgresql")
-
-        with subtest("Postgresql with extension citus is available just after unit start"):
-            machine.succeed(
-                "sudo -u postgres psql -f ${test-sql}"
-            )
-
-        machine.succeed(check_count("SELECT count(*) FROM examples;", 1000))
-
-        machine.shutdown()
-      '';
-    };
-in
-genTests {
-  inherit makeTestFor;
-  filter = _: p: !p.pkgs.citus.meta.broken;
-}
diff --git a/nixos/tests/postgresql/default.nix b/nixos/tests/postgresql/default.nix
index 474f54a17201..91f7694208b1 100644
--- a/nixos/tests/postgresql/default.nix
+++ b/nixos/tests/postgresql/default.nix
@@ -36,7 +36,6 @@ in
 
   # extensions
   anonymizer = importWithArgs ./anonymizer.nix;
-  citus = importWithArgs ./citus.nix;
   pgjwt = importWithArgs ./pgjwt.nix;
   pgvecto-rs = importWithArgs ./pgvecto-rs.nix;
   timescaledb = importWithArgs ./timescaledb.nix;
diff --git a/pkgs/servers/sql/postgresql/ext/citus.nix b/pkgs/servers/sql/postgresql/ext/citus.nix
index 9298156aacd5..a0861ae0aebc 100644
--- a/pkgs/servers/sql/postgresql/ext/citus.nix
+++ b/pkgs/servers/sql/postgresql/ext/citus.nix
@@ -6,6 +6,7 @@
   lz4,
   postgresql,
   postgresqlBuildExtension,
+  postgresqlTestExtension,
   stdenv,
 }:
 
@@ -35,6 +36,33 @@ postgresqlBuildExtension (finalAttrs: {
     lz4
   ];
 
+  passthru.tests.extension = postgresqlTestExtension {
+    inherit (finalAttrs) finalPackage;
+    postgresqlExtraSettings = ''
+      shared_preload_libraries=citus
+    '';
+    sql = ''
+      CREATE EXTENSION citus;
+
+      CREATE TABLE examples (
+        id bigserial,
+        shard_key int,
+        PRIMARY KEY (id, shard_key)
+      );
+
+      SELECT create_distributed_table('examples', 'shard_key');
+
+      INSERT INTO examples (shard_key) SELECT shard % 10 FROM generate_series(1,1000) shard;
+    '';
+    asserts = [
+      {
+        query = "SELECT count(*) FROM examples";
+        expected = "1000";
+        description = "Distributed table can be queried successfully.";
+      }
+    ];
+  };
+
   meta = {
     # "Our soft policy for Postgres version compatibility is to support Citus'
     # latest release with Postgres' 3 latest releases."
