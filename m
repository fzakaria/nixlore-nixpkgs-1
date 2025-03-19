From: "isabel" <isabel@isabelroses.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixosTests.wakapi: migrate to runTest
Date: Wed, 19 Mar 2025 16:32:08 +0000
Message-ID: <391312.patch.f25485b3471d@nixpkgs.nixlore.dev>
In-Reply-To: <391312@nixpkgs.nixlore.dev>
References: <391312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391312/commits/f25485b3471dae17d5c66fcd3a602ac589d95a25
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix |   2 +-
 nixos/tests/wakapi.nix    | 106 +++++++++++++++++++-------------------
 2 files changed, 53 insertions(+), 55 deletions(-)

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 9c2e0c6d7a23..39f6ab9d164a 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1284,7 +1284,7 @@ in {
   vscodium = discoverTests (import ./vscodium.nix);
   vsftpd = handleTest ./vsftpd.nix {};
   waagent = handleTest ./waagent.nix {};
-  wakapi = handleTest ./wakapi.nix {};
+  wakapi = runTest ./wakapi.nix;
   warzone2100 = handleTest ./warzone2100.nix {};
   wasabibackend = handleTest ./wasabibackend.nix {};
   wastebin = handleTest ./wastebin.nix {};
diff --git a/nixos/tests/wakapi.nix b/nixos/tests/wakapi.nix
index 1e2ea7105b4f..14b0a9b3ceb5 100644
--- a/nixos/tests/wakapi.nix
+++ b/nixos/tests/wakapi.nix
@@ -1,67 +1,65 @@
-import ./make-test-python.nix (
-  { lib, ... }:
-  {
-    name = "Wakapi";
+{ lib, ... }:
+{
+  name = "Wakapi";
 
-    nodes = {
-      wakapiPsql = {
-        services.wakapi = {
-          enable = true;
-          settings = {
-            server.port = 3000; # upstream default, set explicitly in case upstream changes it
-            db = {
-              dialect = "postgres"; # `createLocally` only supports postgres
-              host = "/run/postgresql";
-              port = 5432; # service will fail if port is not set
-              name = "wakapi";
-              user = "wakapi";
-            };
+  nodes = {
+    wakapiPsql = {
+      services.wakapi = {
+        enable = true;
+        settings = {
+          server.port = 3000; # upstream default, set explicitly in case upstream changes it
+          db = {
+            dialect = "postgres"; # `createLocally` only supports postgres
+            host = "/run/postgresql";
+            port = 5432; # service will fail if port is not set
+            name = "wakapi";
+            user = "wakapi";
           };
+        };
 
-          # Automatically create our database
-          database.createLocally = true; # only works with Postgresql for now
+        # Automatically create our database
+        database.createLocally = true; # only works with Postgresql for now
 
-          # Created with `cat /dev/urandom | LC_ALL=C tr -dc 'a-zA-Z0-9' | fold -w ${1:-32} | head -n 1`
-          # Prefer passwordSaltFile in production.
-          passwordSalt = "NpqCY7eY7fMoIWYmPx5mAgr6YoSlXSuI";
-        };
+        # Created with `cat /dev/urandom | LC_ALL=C tr -dc 'a-zA-Z0-9' | fold -w ${1:-32} | head -n 1`
+        # Prefer passwordSaltFile in production.
+        passwordSalt = "NpqCY7eY7fMoIWYmPx5mAgr6YoSlXSuI";
       };
+    };
 
-      wakapiSqlite = {
-        services.wakapi = {
-          enable = true;
-          settings = {
-            server.port = 3001;
-            db = {
-              dialect = "sqlite3";
-              name = "wakapi";
-              user = "wakapi";
-            };
+    wakapiSqlite = {
+      services.wakapi = {
+        enable = true;
+        settings = {
+          server.port = 3001;
+          db = {
+            dialect = "sqlite3";
+            name = "wakapi";
+            user = "wakapi";
           };
-
-          passwordSalt = "NpqCY7eY7fMoIWYmPx5mAgr6YoSlXSuI";
         };
+
+        passwordSalt = "NpqCY7eY7fMoIWYmPx5mAgr6YoSlXSuI";
       };
     };
+  };
 
-    # Test that service works under both postgresql and sqlite3
-    # by starting all machines, and curling the default address.
-    # This is not very comprehensive for a test, but it should
-    # catch very basic mistakes in the module.
-    testScript = ''
-      with subtest("Test Wakapi with postgresql backend"):
-        wakapiPsql.start()
-        wakapiPsql.wait_for_unit("wakapi.service")
-        wakapiPsql.wait_for_open_port(3000)
-        wakapiPsql.succeed("curl --fail http://localhost:3000")
+  # Test that service works under both postgresql and sqlite3
+  # by starting all machines, and curling the default address.
+  # This is not very comprehensive for a test, but it should
+  # catch very basic mistakes in the module.
+  testScript = ''
+    with subtest("Test Wakapi with postgresql backend"):
+      wakapiPsql.start()
+      wakapiPsql.wait_for_unit("wakapi.service")
+      wakapiPsql.wait_for_open_port(3000)
+      wakapiPsql.succeed("curl --fail http://localhost:3000")
 
-      with subtest("Test Wakapi with sqlite3 backend"):
-        wakapiSqlite.start()
-        wakapiSqlite.wait_for_unit("wakapi.service")
-        wakapiSqlite.wait_for_open_port(3001)
-        wakapiSqlite.succeed("curl --fail http://localhost:3001")
-    '';
+    with subtest("Test Wakapi with sqlite3 backend"):
+      wakapiSqlite.start()
+      wakapiSqlite.wait_for_unit("wakapi.service")
+      wakapiSqlite.wait_for_open_port(3001)
+      wakapiSqlite.succeed("curl --fail http://localhost:3001")
+  '';
 
-    meta.maintainers = [ lib.maintainers.NotAShelf ];
-  }
-)
+  meta.maintainers = [ lib.maintainers.NotAShelf ];
+}
