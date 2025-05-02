From: "Bruno BELANYI" <bruno@belanyi.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixosTests.tandoor-recipes: use 'database.createLocally'
Date: Fri, 02 May 2025 16:33:40 +0000
Message-ID: <403669.patch.edbd8e3ff661@nixpkgs.nixlore.dev>
In-Reply-To: <403669@nixpkgs.nixlore.dev>
References: <403669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403669/commits/edbd8e3ff6615dc28f1b43788669df659ba79444
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/tandoor-recipes.nix | 24 +-----------------------
 1 file changed, 1 insertion(+), 23 deletions(-)

diff --git a/nixos/tests/tandoor-recipes.nix b/nixos/tests/tandoor-recipes.nix
index 09a803c98855..025f1b6e2774 100644
--- a/nixos/tests/tandoor-recipes.nix
+++ b/nixos/tests/tandoor-recipes.nix
@@ -8,29 +8,7 @@
     {
       services.tandoor-recipes = {
         enable = true;
-        extraConfig = {
-          DB_ENGINE = "django.db.backends.postgresql";
-          POSTGRES_HOST = "/run/postgresql";
-          POSTGRES_USER = "tandoor_recipes";
-          POSTGRES_DB = "tandoor_recipes";
-        };
-      };
-
-      services.postgresql = {
-        enable = true;
-        ensureDatabases = [ "tandoor_recipes" ];
-        ensureUsers = [
-          {
-            name = "tandoor_recipes";
-            ensureDBOwnership = true;
-          }
-        ];
-      };
-
-      systemd.services = {
-        tandoor-recipes = {
-          after = [ "postgresql.target" ];
-        };
+        database.createLocally = true;
       };
     };
 
