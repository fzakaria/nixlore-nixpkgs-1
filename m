From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] postgresqlPackages.tsja: move test from VM to postgresqlTestExtension
Date: Sat, 12 Apr 2025 20:17:29 +0000
Message-ID: <398205.patch.3af009b416db@nixpkgs.nixlore.dev>
In-Reply-To: <398205@nixpkgs.nixlore.dev>
References: <398205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398205/commits/3af009b416db3ced8119bf757b2af860d82c0047
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/postgresql/default.nix       |  1 -
 nixos/tests/postgresql/tsja.nix          | 48 ------------------------
 pkgs/servers/sql/postgresql/ext/tsja.nix | 15 +++++++-
 3 files changed, 14 insertions(+), 50 deletions(-)
 delete mode 100644 nixos/tests/postgresql/tsja.nix

diff --git a/nixos/tests/postgresql/default.nix b/nixos/tests/postgresql/default.nix
index dade2542edb7..8dd0619570cc 100644
--- a/nixos/tests/postgresql/default.nix
+++ b/nixos/tests/postgresql/default.nix
@@ -38,6 +38,5 @@ in
   anonymizer = importWithArgs ./anonymizer.nix;
   pgjwt = importWithArgs ./pgjwt.nix;
   pgvecto-rs = importWithArgs ./pgvecto-rs.nix;
-  tsja = importWithArgs ./tsja.nix;
   wal2json = importWithArgs ./wal2json.nix;
 }
diff --git a/nixos/tests/postgresql/tsja.nix b/nixos/tests/postgresql/tsja.nix
deleted file mode 100644
index 4cc5bd124139..000000000000
--- a/nixos/tests/postgresql/tsja.nix
+++ /dev/null
@@ -1,48 +0,0 @@
-{
-  pkgs,
-  makeTest,
-  genTests,
-}:
-
-let
-  inherit (pkgs) lib;
-
-  makeTestFor =
-    package:
-    makeTest {
-      name = "tsja-${package.name}";
-      meta = {
-        maintainers = with lib.maintainers; [ chayleaf ];
-      };
-
-      nodes.master =
-        { ... }:
-        {
-          services.postgresql = {
-            inherit package;
-            enable = true;
-            enableJIT = lib.hasInfix "-jit-" package.name;
-            extensions =
-              ps: with ps; [
-                tsja
-              ];
-          };
-        };
-
-      testScript = ''
-        start_all()
-        master.wait_for_unit("postgresql")
-        master.succeed("sudo -u postgres psql -f /run/current-system/sw/share/postgresql/extension/libtsja_dbinit.sql")
-        # make sure "日本語" is parsed as a separate lexeme
-        master.succeed("""
-          sudo -u postgres \\
-            psql -c "SELECT * FROM ts_debug('japanese', 'PostgreSQLで日本語のテキスト検索ができます。')" \\
-              | grep "{日本語}"
-        """)
-      '';
-    };
-in
-genTests {
-  inherit makeTestFor;
-  filter = _: p: !p.pkgs.tsja.meta.broken;
-}
diff --git a/pkgs/servers/sql/postgresql/ext/tsja.nix b/pkgs/servers/sql/postgresql/ext/tsja.nix
index 74517651b4b7..f9ea021b76b2 100644
--- a/pkgs/servers/sql/postgresql/ext/tsja.nix
+++ b/pkgs/servers/sql/postgresql/ext/tsja.nix
@@ -4,6 +4,7 @@
   mecab,
   nixosTests,
   postgresql,
+  postgresqlTestExtension,
   stdenv,
 }:
 
@@ -35,7 +36,19 @@ stdenv.mkDerivation (finalAttrs: {
     mv dbinit_libtsja.txt $out/share/postgresql/extension/libtsja_dbinit.sql
   '';
 
-  passthru.tests = nixosTests.postgresql.tsja.passthru.override postgresql;
+  passthru.tests.extension = postgresqlTestExtension {
+    inherit (finalAttrs) finalPackage;
+    sql = ''
+      \i ${finalAttrs.finalPackage}/share/postgresql/extension/libtsja_dbinit.sql
+    '';
+    asserts = [
+      {
+        query = "EXISTS (SELECT 1 FROM ts_debug('japanese', 'PostgreSQLで日本語のテキスト検索ができます。') WHERE lexemes = '{日本語}')";
+        expected = "true";
+        description = "make sure '日本語' is parsed as a separate lexeme";
+      }
+    ];
+  };
 
   meta = {
     description = "PostgreSQL extension implementing Japanese text search";
