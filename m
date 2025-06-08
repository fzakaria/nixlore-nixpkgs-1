From: "e0" <eliasoderso@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] nixos/kutt: rewrite options
Date: Sun, 08 Jun 2025 16:14:18 +0000
Message-ID: <415055.patch.34abdc3a2b50@nixpkgs.nixlore.dev>
In-Reply-To: <415055@nixpkgs.nixlore.dev>
References: <415055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415055/commits/34abdc3a2b509f583314f2e68bc450755b6c8bb3
X-GitHub-Login: e042
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/kutt.nix | 83 +++++++++++++++---------
 1 file changed, 51 insertions(+), 32 deletions(-)

diff --git a/nixos/modules/services/web-apps/kutt.nix b/nixos/modules/services/web-apps/kutt.nix
index c1bfccbe84dc..18dbcadd0ee7 100644
--- a/nixos/modules/services/web-apps/kutt.nix
+++ b/nixos/modules/services/web-apps/kutt.nix
@@ -8,21 +8,23 @@
 let
   cfg = config.services.kutt;
 
-  settings = lib.mkMerge ([
-    cfg.settings
-    (lib.optionalAttrs cfg.configureRedis {
-      REDIS_ENABLED = "true";
-    })
-    (lib.optionalAttrs cfg.configureNginx {
-      TRUST_PROXY = "true";
-    })
-    (lib.optionalAttrs cfg.configurePostgres {
-      DB_CLIENT = "pg";
-      DB_HOST = "/run/postgresql";
-      DB_NAME = cfg.user;
-      DB_USER = cfg.user;
-    })
-  ]);
+  settings = lib.attrsets.mapAttrs (name: value: toString value) (
+    lib.mkMerge ([
+      cfg.settings
+      (lib.optionalAttrs cfg.configureRedis {
+        REDIS_ENABLED = "true";
+      })
+      (lib.optionalAttrs cfg.configureNginx {
+        TRUST_PROXY = "true";
+      })
+      (lib.optionalAttrs cfg.configurePostgres {
+        DB_CLIENT = "pg";
+        DB_HOST = "/run/postgresql";
+        DB_NAME = cfg.user;
+        DB_USER = cfg.user;
+      })
+    ])
+  );
 
 in
 {
@@ -71,19 +73,43 @@ in
         description = "Group account under which the Kutt service runs.";
       };
 
-      configureRedis = mkEnableOption "Whether to configure kutt to use a local Redis server";
-      configurePostgres = mkEnableOption "Whether to configure kutt to use the the local postgresql server";
-      configureNginx = mkEnableOption "Whether to configure kutt to use nginx as reverse proxy";
+      configureRedis = mkEnableOption "Whether to configure Kutt to use a local Redis server";
+      configurePostgres = mkEnableOption "Whether to configure Kutt to use the the local postgresql server";
+      configureNginx = mkEnableOption "Whether to configure Kutt to use nginx as reverse proxy";
 
       settings = mkOption {
-        type = with types; attrsOf str;
         default = { };
-        example = {
-          PORT = "3000";
-          SITE_NAME = "Kutt";
-          DEFAULT_DOMAIN = "kutt.example.org";
-          LINK_LENGTH = "6";
-        };
+        type =
+          with types;
+          (submodule {
+            freeformType = attrsOf (oneOf [
+              str
+              int
+              bool
+            ]);
+            options = {
+              PORT = mkOption {
+                type = port;
+                default = 3000;
+                description = "The port on which Kutt should listen";
+              };
+              SITE_NAME = mkOption {
+                type = str;
+                default = "Kutt";
+                description = "The site name for the Kutt instance";
+              };
+              DEFAULT_DOMAIN = mkOption {
+                type = str;
+                default = "localhost:3000";
+                description = "The domain that Kutt should use";
+              };
+              LINK_LENGTH = mkOption {
+                type = int;
+                default = 6;
+                description = "The length for shortened links";
+              };
+            };
+          });
         description = "Configuration for Kutt, see <https://github.com/thedevs-network/kutt?tab=readme-ov-file#configuration>";
       };
     };
@@ -96,13 +122,6 @@ in
 
     users.groups.kutt = lib.mkIf (cfg.group == "kutt") { };
 
-    services.kutt.settings = with lib; {
-      PORT = mkDefault "3000";
-      SITE_NAME = mkDefault "Kutt";
-      DEFAULT_DOMAIN = mkDefault "kutt.example.org";
-      LINK_LENGTH = mkDefault "6";
-    };
-
     systemd.services.kutt = {
       description = "Kutt URL Shortener Service";
       after = [
