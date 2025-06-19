From: "Anton Tetov" <anton@tetov.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/karakeep: expose meilisearch dumpless upgrades
Date: Thu, 19 Jun 2025 12:34:31 +0000
Message-ID: <418146.patch.d84209398565@nixpkgs.nixlore.dev>
In-Reply-To: <418146@nixpkgs.nixlore.dev>
References: <418146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418146/commits/d84209398565d771b6e1e7bf52ecf0550e78d5be
X-GitHub-Login: tetov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/karakeep.nix | 21 ++++++++++++++++++--
 1 file changed, 19 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/web-apps/karakeep.nix b/nixos/modules/services/web-apps/karakeep.nix
index df431d89c3a9..2f288f02a534 100644
--- a/nixos/modules/services/web-apps/karakeep.nix
+++ b/nixos/modules/services/web-apps/karakeep.nix
@@ -90,6 +90,22 @@ in
             required for text search.
           '';
         };
+
+        # TODO: remove when this is either handled by karakeep or becomes default
+        #       in services.meilisearch.
+        experimental_dumpless_upgrade = lib.mkOption {
+          default = true;
+          description = ''
+            Whether to enable (experimental) dumpless upgrade of the search index.
+            Allows upgrading Meilisearch without manually dumping and importing
+            the database.
+            {option}`services.meilisearch.settings.experimental_dumpless_upgrade`
+            overrides this option if set explicitly.
+
+            More information at https://www.meilisearch.com/docs/learn/update_and_migration/updating#dumpless-upgrade
+          '';
+          type = lib.types.bool;
+        };
       };
     };
   };
@@ -103,8 +119,9 @@ in
       group = "karakeep";
     };
 
-    services.meilisearch = lib.mkIf cfg.meilisearch.enable {
-      enable = true;
+    services.meilisearch = {
+      enable = cfg.meilisearch.enable;
+      settings.experimental_dumpless_upgrade = lib.mkDefault cfg.meilisearch.experimental_dumpless_upgrade;
     };
 
     systemd.services.karakeep-init = {
