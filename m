From: "Sophie Taylor" <sophie@spacekitteh.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] services.kanidm: Fix type-o
Date: Fri, 14 Mar 2025 00:14:46 +0000
Message-ID: <389686.patch.4a4c17f8afde@nixpkgs.nixlore.dev>
In-Reply-To: <389686@nixpkgs.nixlore.dev>
References: <389686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389686/commits/4a4c17f8afded4a805e7ab9248465af3618704fc
X-GitHub-Login: spacekitteh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/security/kanidm.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/security/kanidm.nix b/nixos/modules/services/security/kanidm.nix
index 45c0cd8cf300..5853940e6758 100644
--- a/nixos/modules/services/security/kanidm.nix
+++ b/nixos/modules/services/security/kanidm.nix
@@ -790,7 +790,7 @@ in
       ++ concatLists (
         flip mapAttrsToList (filterPresent cfg.provision.systems.oauth2) (
           oauth2: oauth2Cfg:
-          (optionals (cfg.provision.extraJsonFile == null) (
+          (optional (cfg.provision.extraJsonFile == null) (
             assertGroupsKnown "services.kanidm.provision.systems.oauth2.${oauth2}.scopeMaps" (
               attrNames oauth2Cfg.scopeMaps
             )
