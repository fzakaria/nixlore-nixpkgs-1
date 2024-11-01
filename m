From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/17] postgresqlPackages.tsja: make passthru.tests work with correct package
Date: Fri, 01 Nov 2024 20:00:45 +0000
Message-ID: <352966.patch.6d7da20a9044@nixpkgs.nixlore.dev>
In-Reply-To: <352966@nixpkgs.nixlore.dev>
References: <352966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352966/commits/6d7da20a9044a6a37d5c83ca7a467e4193b3cca9
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same reasoning as commit before.
---
 nixos/tests/tsja.nix                     | 71 ++++++++++++++----------
 pkgs/servers/sql/postgresql/ext/tsja.nix |  2 +-
 2 files changed, 44 insertions(+), 29 deletions(-)

diff --git a/nixos/tests/tsja.nix b/nixos/tests/tsja.nix
index f34358ff3f5f..493b6d56165e 100644
--- a/nixos/tests/tsja.nix
+++ b/nixos/tests/tsja.nix
@@ -1,32 +1,47 @@
-import ./make-test-python.nix ({ pkgs, lib, ...} : {
-  name = "tsja";
-  meta = {
-    maintainers = with lib.maintainers; [ chayleaf ];
-  };
+{ system ? builtins.currentSystem
+, config ? {}
+, pkgs ? import ../.. { inherit system config; }
+}:
 
-  nodes = {
-    master =
-      { config, ... }:
+with import ../lib/testing-python.nix { inherit system pkgs; };
 
-      {
-        services.postgresql = {
-          enable = true;
-          extraPlugins = ps: with ps; [
-            tsja
-          ];
-        };
+let
+  makeTsjaTest = postgresqlPackage:
+    makeTest {
+      name = "tsja-${postgresqlPackage.name}";
+      meta = {
+        maintainers = with lib.maintainers; [ chayleaf ];
       };
-  };
 
-  testScript = ''
-    start_all()
-    master.wait_for_unit("postgresql")
-    master.succeed("sudo -u postgres psql -f /run/current-system/sw/share/postgresql/extension/libtsja_dbinit.sql")
-    # make sure "日本語" is parsed as a separate lexeme
-    master.succeed("""
-      sudo -u postgres \\
-        psql -c "SELECT * FROM ts_debug('japanese', 'PostgreSQLで日本語のテキスト検索ができます。')" \\
-          | grep "{日本語}"
-    """)
-  '';
-})
+      nodes = {
+        master =
+          { config, ... }:
+
+          {
+            services.postgresql = {
+              enable = true;
+              package = postgresqlPackage;
+              extraPlugins = ps: with ps; [
+                tsja
+              ];
+            };
+          };
+      };
+
+      testScript = ''
+        start_all()
+        master.wait_for_unit("postgresql")
+        master.succeed("sudo -u postgres psql -f /run/current-system/sw/share/postgresql/extension/libtsja_dbinit.sql")
+        # make sure "日本語" is parsed as a separate lexeme
+        master.succeed("""
+          sudo -u postgres \\
+            psql -c "SELECT * FROM ts_debug('japanese', 'PostgreSQLで日本語のテキスト検索ができます。')" \\
+              | grep "{日本語}"
+        """)
+      '';
+    };
+in
+pkgs.lib.concatMapAttrs (n: p: { ${n} = makeTsjaTest p; }) pkgs.postgresqlVersions
+// {
+  passthru.override = p: makeTsjaTest p;
+}
diff --git a/pkgs/servers/sql/postgresql/ext/tsja.nix b/pkgs/servers/sql/postgresql/ext/tsja.nix
index f0b9238f59ef..38df785e7f7c 100644
--- a/pkgs/servers/sql/postgresql/ext/tsja.nix
+++ b/pkgs/servers/sql/postgresql/ext/tsja.nix
@@ -32,7 +32,7 @@ stdenv.mkDerivation rec {
     mv dbinit_libtsja.txt $out/share/postgresql/extension/libtsja_dbinit.sql
   '';
 
-  passthru.tests.tsja = nixosTests.tsja;
+  passthru.tests = nixosTests.tsja.passthru.override postgresql;
 
   meta = with lib; {
     description = "PostgreSQL extension implementing Japanese text search";
