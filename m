From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oxidized: fix symlink
Date: Fri, 30 May 2025 11:12:13 +0000
Message-ID: <412307.patch.ffa82b9ad412@nixpkgs.nixlore.dev>
In-Reply-To: <412307@nixpkgs.nixlore.dev>
References: <412307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412307/commits/ffa82b9ad4127bdf80b396a579ba3512d75ec963
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 99bdbcbd01fad57248468275247688de03357aa1)
---
 nixos/modules/services/admin/oxidized.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/admin/oxidized.nix b/nixos/modules/services/admin/oxidized.nix
index 44b28991feab..7c99e395adb5 100644
--- a/nixos/modules/services/admin/oxidized.nix
+++ b/nixos/modules/services/admin/oxidized.nix
@@ -124,7 +124,7 @@ in
         };
 
         "${cfg.dataDir}/.config/oxidized/config" = {
-          L = {
+          "L+" = {
             argument = "${cfg.configFile}";
             user = cfg.user;
             group = cfg.group;
@@ -134,7 +134,7 @@ in
       }
       // lib.optionalAttrs (cfg.routerDB != null) {
         "${cfg.dataDir}/.config/oxidized/router.db" = {
-          L = {
+          "L+" = {
             argument = "${cfg.routerDB}";
             user = cfg.user;
             group = cfg.group;
