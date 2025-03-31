From: "Piotr Kwiecinski" <2151333+piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixosTests.firefly-iii: migrate to runTest
Date: Mon, 31 Mar 2025 21:00:15 +0000
Message-ID: <395013.patch.d235e9cd90b0@nixpkgs.nixlore.dev>
In-Reply-To: <395013@nixpkgs.nixlore.dev>
References: <395013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395013/commits/d235e9cd90b0522dc8ffc0b13e45caf8db373aef
X-GitHub-Login: piotrkwiecinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Part of #386873
---
 nixos/tests/all-tests.nix   |   2 +-
 nixos/tests/firefly-iii.nix | 210 ++++++++++++++++++------------------
 2 files changed, 105 insertions(+), 107 deletions(-)

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 7d8af87cd9eb..b9b58e3d7ff6 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -398,7 +398,7 @@ in {
   fider = runTest ./fider.nix;
   filesender = handleTest ./filesender.nix {};
   filesystems-overlayfs = runTest ./filesystems-overlayfs.nix;
-  firefly-iii = handleTest ./firefly-iii.nix {};
+  firefly-iii = runTest ./firefly-iii.nix;
   firefly-iii-data-importer = handleTest ./firefly-iii-data-importer.nix {};
   firefox = runTest {
     imports = [./firefox.nix ];
diff --git a/nixos/tests/firefly-iii.nix b/nixos/tests/firefly-iii.nix
index 290d07711002..35a695a057ac 100644
--- a/nixos/tests/firefly-iii.nix
+++ b/nixos/tests/firefly-iii.nix
@@ -1,119 +1,117 @@
-import ./make-test-python.nix (
-  { lib, ... }:
+{ lib, ... }:
 
-  let
-    db-pass = "Test2Test2";
-    app-key = "TestTestTestTestTestTestTestTest";
-  in
-  {
-    name = "firefly-iii";
-    meta.maintainers = [ lib.maintainers.savyajha ];
+let
+  db-pass = "Test2Test2";
+  app-key = "TestTestTestTestTestTestTestTest";
+in
+{
+  name = "firefly-iii";
+  meta.maintainers = [ lib.maintainers.savyajha ];
 
-    nodes.fireflySqlite =
-      { config, ... }:
-      {
-        environment.etc = {
-          "firefly-iii-appkey".text = app-key;
-        };
-        services.firefly-iii = {
-          enable = true;
-          enableNginx = true;
-          settings = {
-            APP_KEY_FILE = "/etc/firefly-iii-appkey";
-            LOG_CHANNEL = "stdout";
-            SITE_OWNER = "mail@example.com";
-          };
+  nodes.fireflySqlite =
+    { config, ... }:
+    {
+      environment.etc = {
+        "firefly-iii-appkey".text = app-key;
+      };
+      services.firefly-iii = {
+        enable = true;
+        enableNginx = true;
+        settings = {
+          APP_KEY_FILE = "/etc/firefly-iii-appkey";
+          LOG_CHANNEL = "stdout";
+          SITE_OWNER = "mail@example.com";
         };
       };
+    };
 
-    nodes.fireflyPostgresql =
-      { config, pkgs, ... }:
-      {
-        environment.etc = {
-          "firefly-iii-appkey".text = app-key;
-          "postgres-pass".text = db-pass;
-        };
-        services.firefly-iii = {
-          enable = true;
-          enableNginx = true;
-          settings = {
-            APP_KEY_FILE = "/etc/firefly-iii-appkey";
-            LOG_CHANNEL = "stdout";
-            SITE_OWNER = "mail@example.com";
-            DB_CONNECTION = "pgsql";
-            DB_DATABASE = "firefly";
-            DB_USERNAME = "firefly";
-            DB_PASSWORD_FILE = "/etc/postgres-pass";
-            PGSQL_SCHEMA = "firefly";
-          };
+  nodes.fireflyPostgresql =
+    { config, pkgs, ... }:
+    {
+      environment.etc = {
+        "firefly-iii-appkey".text = app-key;
+        "postgres-pass".text = db-pass;
+      };
+      services.firefly-iii = {
+        enable = true;
+        enableNginx = true;
+        settings = {
+          APP_KEY_FILE = "/etc/firefly-iii-appkey";
+          LOG_CHANNEL = "stdout";
+          SITE_OWNER = "mail@example.com";
+          DB_CONNECTION = "pgsql";
+          DB_DATABASE = "firefly";
+          DB_USERNAME = "firefly";
+          DB_PASSWORD_FILE = "/etc/postgres-pass";
+          PGSQL_SCHEMA = "firefly";
         };
+      };
 
-        services.postgresql = {
-          enable = true;
-          package = pkgs.postgresql_16;
-          authentication = ''
-            local all postgres peer
-            local firefly firefly password
-          '';
-          initialScript = pkgs.writeText "firefly-init.sql" ''
-            CREATE USER "firefly" WITH LOGIN PASSWORD '${db-pass}';
-            CREATE DATABASE "firefly" WITH OWNER "firefly";
-            \c firefly
-            CREATE SCHEMA AUTHORIZATION firefly;
-          '';
-        };
+      services.postgresql = {
+        enable = true;
+        package = pkgs.postgresql_16;
+        authentication = ''
+          local all postgres peer
+          local firefly firefly password
+        '';
+        initialScript = pkgs.writeText "firefly-init.sql" ''
+          CREATE USER "firefly" WITH LOGIN PASSWORD '${db-pass}';
+          CREATE DATABASE "firefly" WITH OWNER "firefly";
+          \c firefly
+          CREATE SCHEMA AUTHORIZATION firefly;
+        '';
       };
+    };
 
-    nodes.fireflyMysql =
-      { config, pkgs, ... }:
-      {
-        environment.etc = {
-          "firefly-iii-appkey".text = app-key;
-          "mysql-pass".text = db-pass;
-        };
-        services.firefly-iii = {
-          enable = true;
-          enableNginx = true;
-          settings = {
-            APP_KEY_FILE = "/etc/firefly-iii-appkey";
-            LOG_CHANNEL = "stdout";
-            SITE_OWNER = "mail@example.com";
-            DB_CONNECTION = "mysql";
-            DB_DATABASE = "firefly";
-            DB_USERNAME = "firefly";
-            DB_PASSWORD_FILE = "/etc/mysql-pass";
-            DB_SOCKET = "/run/mysqld/mysqld.sock";
-          };
+  nodes.fireflyMysql =
+    { config, pkgs, ... }:
+    {
+      environment.etc = {
+        "firefly-iii-appkey".text = app-key;
+        "mysql-pass".text = db-pass;
+      };
+      services.firefly-iii = {
+        enable = true;
+        enableNginx = true;
+        settings = {
+          APP_KEY_FILE = "/etc/firefly-iii-appkey";
+          LOG_CHANNEL = "stdout";
+          SITE_OWNER = "mail@example.com";
+          DB_CONNECTION = "mysql";
+          DB_DATABASE = "firefly";
+          DB_USERNAME = "firefly";
+          DB_PASSWORD_FILE = "/etc/mysql-pass";
+          DB_SOCKET = "/run/mysqld/mysqld.sock";
         };
+      };
 
-        services.mysql = {
-          enable = true;
-          package = pkgs.mariadb;
-          initialScript = pkgs.writeText "firefly-init.sql" ''
-            create database firefly DEFAULT CHARACTER SET utf8mb4;
-            create user 'firefly'@'localhost' identified by '${db-pass}';
-            grant all on firefly.* to 'firefly'@'localhost';
-          '';
-          settings.mysqld.character-set-server = "utf8mb4";
-        };
+      services.mysql = {
+        enable = true;
+        package = pkgs.mariadb;
+        initialScript = pkgs.writeText "firefly-init.sql" ''
+          create database firefly DEFAULT CHARACTER SET utf8mb4;
+          create user 'firefly'@'localhost' identified by '${db-pass}';
+          grant all on firefly.* to 'firefly'@'localhost';
+        '';
+        settings.mysqld.character-set-server = "utf8mb4";
       };
+    };
 
-    testScript = ''
-      fireflySqlite.wait_for_unit("phpfpm-firefly-iii.service")
-      fireflySqlite.wait_for_unit("nginx.service")
-      fireflySqlite.succeed("curl -fvvv -Ls http://localhost/ | grep 'Firefly III'")
-      fireflySqlite.succeed("curl -fvvv -Ls http://localhost/v1/js/app.js")
-      fireflySqlite.succeed("systemctl start firefly-iii-cron.service")
-      fireflyPostgresql.wait_for_unit("phpfpm-firefly-iii.service")
-      fireflyPostgresql.wait_for_unit("nginx.service")
-      fireflyPostgresql.wait_for_unit("postgresql.service")
-      fireflyPostgresql.succeed("curl -fvvv -Ls http://localhost/ | grep 'Firefly III'")
-      fireflyPostgresql.succeed("systemctl start firefly-iii-cron.service")
-      fireflyMysql.wait_for_unit("phpfpm-firefly-iii.service")
-      fireflyMysql.wait_for_unit("nginx.service")
-      fireflyMysql.wait_for_unit("mysql.service")
-      fireflyMysql.succeed("curl -fvvv -Ls http://localhost/ | grep 'Firefly III'")
-      fireflyMysql.succeed("systemctl start firefly-iii-cron.service")
-    '';
-  }
-)
+  testScript = ''
+    fireflySqlite.wait_for_unit("phpfpm-firefly-iii.service")
+    fireflySqlite.wait_for_unit("nginx.service")
+    fireflySqlite.succeed("curl -fvvv -Ls http://localhost/ | grep 'Firefly III'")
+    fireflySqlite.succeed("curl -fvvv -Ls http://localhost/v1/js/app.js")
+    fireflySqlite.succeed("systemctl start firefly-iii-cron.service")
+    fireflyPostgresql.wait_for_unit("phpfpm-firefly-iii.service")
+    fireflyPostgresql.wait_for_unit("nginx.service")
+    fireflyPostgresql.wait_for_unit("postgresql.service")
+    fireflyPostgresql.succeed("curl -fvvv -Ls http://localhost/ | grep 'Firefly III'")
+    fireflyPostgresql.succeed("systemctl start firefly-iii-cron.service")
+    fireflyMysql.wait_for_unit("phpfpm-firefly-iii.service")
+    fireflyMysql.wait_for_unit("nginx.service")
+    fireflyMysql.wait_for_unit("mysql.service")
+    fireflyMysql.succeed("curl -fvvv -Ls http://localhost/ | grep 'Firefly III'")
+    fireflyMysql.succeed("systemctl start firefly-iii-cron.service")
+  '';
+}
