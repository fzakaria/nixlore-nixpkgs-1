From: "RaHoni" <honisuess@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] bacula: Make it possible to overwrite catalog
Date: Mon, 15 Jul 2024 14:43:39 +0000
Message-ID: <327387.patch.82b5830648fe@nixpkgs.nixlore.dev>
In-Reply-To: <327387@nixpkgs.nixlore.dev>
References: <327387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327387/commits/82b5830648fe96e781458fb3a061db18625efd77
X-GitHub-Login: RaHoni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/backup/bacula.nix | 20 +++++++++++++++-----
 1 file changed, 15 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/services/backup/bacula.nix b/nixos/modules/services/backup/bacula.nix
index 40cdfaa82953..1e19fec7d42b 100644
--- a/nixos/modules/services/backup/bacula.nix
+++ b/nixos/modules/services/backup/bacula.nix
@@ -123,11 +123,7 @@ let
       ${dir_cfg.extraDirectorConfig}
     }
 
-    Catalog {
-      Name = PostgreSQL;
-      dbname = bacula;
-      user = bacula;
-    }
+    ${dir_cfg.catalog}
 
     Messages {
       Name = Standard;
@@ -589,6 +585,20 @@ in {
         '';
       };
 
+      catalog = mkOption {
+        default = ''
+          Catalog {
+            Name = PostgreSQL;
+            dbname = bacula;
+            user = bacula;
+          }
+        '';
+        type = types.str;
+        description = mdDoc ''
+          Option to overwrite the catalog.
+        '';
+      };
+
       port = mkOption {
         default = 9101;
         type = types.port;
