From: "Florian Agbuya" <fa@m-labs.ph>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flarum: fix 'mysql' has been renamed to/replaced by 'mariadb'
Date: Tue, 19 Nov 2024 01:25:43 +0000
Message-ID: <357130.patch.99e26dd556a9@nixpkgs.nixlore.dev>
In-Reply-To: <357130@nixpkgs.nixlore.dev>
References: <357130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357130/commits/99e26dd556a9855863230568beddf7a88352feea
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 75a6be16843c6bb8e173d5be765b04c6f56f4537)
---
 nixos/modules/services/web-apps/flarum.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/flarum.nix b/nixos/modules/services/web-apps/flarum.nix
index 129f5a282681..219fd713fa5c 100644
--- a/nixos/modules/services/web-apps/flarum.nix
+++ b/nixos/modules/services/web-apps/flarum.nix
@@ -163,7 +163,7 @@ in {
 
     services.mysql = mkIf cfg.enable {
       enable = true;
-      package = pkgs.mysql;
+      package = pkgs.mariadb;
       ensureDatabases = [cfg.database.database];
       ensureUsers = [
         {
