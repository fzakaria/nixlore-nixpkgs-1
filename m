From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tandoor-recipes: fix default user and group creation
Date: Mon, 03 Mar 2025 09:07:03 +0000
Message-ID: <386648.patch.dd82cce76670@nixpkgs.nixlore.dev>
In-Reply-To: <386648@nixpkgs.nixlore.dev>
References: <386648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386648/commits/dd82cce76670a16c7f21e1bd769eee0d45d58fe5
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 nixos/modules/services/misc/tandoor-recipes.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/misc/tandoor-recipes.nix b/nixos/modules/services/misc/tandoor-recipes.nix
index 371a1ee6a7e8..b56185bd0c45 100644
--- a/nixos/modules/services/misc/tandoor-recipes.nix
+++ b/nixos/modules/services/misc/tandoor-recipes.nix
@@ -92,14 +92,14 @@ in
 
   config = lib.mkIf cfg.enable {
     users.users = lib.mkIf (cfg.user == "tandoor_recipes") {
-      tandoor-recipes = {
+      tandoor_recipes = {
         inherit (cfg) group;
         isSystemUser = true;
       };
     };
 
     users.groups = lib.mkIf (cfg.group == "tandoor_recipes") {
-      tandoor-recipes = { };
+      tandoor_recipes = { };
     };
 
     systemd.services.tandoor-recipes = {
