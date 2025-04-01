From: "Yureka" <yureka@cyberchaos.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/tests/ferretdb: use documentdb, remove sqlite
Date: Tue, 01 Apr 2025 16:03:07 +0000
Message-ID: <395216.patch.6bfb06eb1bd4@nixpkgs.nixlore.dev>
In-Reply-To: <395216@nixpkgs.nixlore.dev>
References: <395216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395216/commits/6bfb06eb1bd4445fc8580c7b6560f0c35f5eef76
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/ferretdb.nix | 35 ++++++++++++++++++++---------------
 1 file changed, 20 insertions(+), 15 deletions(-)

diff --git a/nixos/tests/ferretdb.nix b/nixos/tests/ferretdb.nix
index 8148bb344576..57b7d716ab36 100644
--- a/nixos/tests/ferretdb.nix
+++ b/nixos/tests/ferretdb.nix
@@ -9,7 +9,7 @@ let
     machine.start()
     machine.wait_for_unit("ferretdb.service")
     machine.wait_for_open_port(27017)
-    machine.succeed("mongosh --eval 'use myNewDatabase;' --eval 'db.myCollection.insertOne( { x: 1 } );'")
+    machine.succeed("mongosh -u ferretdb -p ferretdb --eval 'use myNewDatabase;' --eval 'db.myCollection.insertOne( { x: 1 } );'")
   '';
 in
 with import ../lib/testing-python.nix { inherit system; };
@@ -42,21 +42,26 @@ with import ../lib/testing-python.nix { inherit system; };
               ensureDBOwnership = true;
             }
           ];
-        };
-
-        environment.systemPackages = with pkgs; [ mongosh ];
-      };
-  };
-
-  sqlite = makeTest {
-    inherit testScript;
-    name = "ferretdb-sqlite";
-    meta.maintainers = with lib.maintainers; [ julienmalka ];
+          extensions =
+            ps: with ps; [
+              documentdb-ferretdb
+              pg_cron
+              pgvector
+              postgis
+              rum
+            ];
 
-    nodes.machine =
-      { pkgs, ... }:
-      {
-        services.ferretdb.enable = true;
+            settings = {
+              "documentdb.enableLetAndCollationForQueryMatch"  = true;
+              "documentdb.enableNowSystemVariable"             = true;
+              "documentdb.enableSortbyIdPushDownToPrimaryKey"  = true;
+              "documentdb.enableSchemaValidation"              = true;
+              "documentdb.enableBypassDocumentValidation"      = true;
+              "documentdb.enableUserCrud"                      = true;
+              "documentdb.maxUserLimit"                        = 100;
+              shared_preload_libraries = "pg_cron,pg_documentdb_core,pg_documentdb";
+            };
+        };
 
         environment.systemPackages = with pkgs; [ mongosh ];
       };
