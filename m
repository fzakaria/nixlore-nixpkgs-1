From: "Simon Hauser" <simon.hauser@helsinki-systems.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/tests/mysql-autobackup: fix eval
Date: Wed, 05 Feb 2025 12:52:11 +0000
Message-ID: <379600.patch.e5f5eff45c5a@nixpkgs.nixlore.dev>
In-Reply-To: <379600@nixpkgs.nixlore.dev>
References: <379600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379600/commits/e5f5eff45c5a1cdaca359894455ed2b4f04bd9ab
X-GitHub-Login: Conni2461
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/mysql/mysql-autobackup.nix | 28 +++++++++++++++-----------
 1 file changed, 16 insertions(+), 12 deletions(-)

diff --git a/nixos/tests/mysql/mysql-autobackup.nix b/nixos/tests/mysql/mysql-autobackup.nix
index 80dbb47adcd2..09de1d46f93c 100644
--- a/nixos/tests/mysql/mysql-autobackup.nix
+++ b/nixos/tests/mysql/mysql-autobackup.nix
@@ -20,19 +20,23 @@ let
       meta.maintainers = [ lib.maintainers.aanderse ];
 
       nodes.machine = {
-        services.mysql = {
-          inherit package;
-          enable = true;
-          initialDatabases = [
-            {
-              name = "testdb";
-              schema = ./testdb.sql;
-            }
-          ];
-        };
+        services = {
+          mysql = {
+            inherit package;
+            enable = true;
+            initialDatabases = [
+              {
+                name = "testdb";
+                schema = ./testdb.sql;
+              }
+            ];
+          };
 
-        services.automysqlbackup.enable = true;
-        automysqlbackup.settings.mysql_dump_port = "";
+          automysqlbackup = {
+            enable = true;
+            settings.mysql_dump_port = "";
+          };
+        };
       };
 
       testScript = ''
