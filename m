From: "Marc Scholten" <marc@digitallyinduced.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] haskellPackages.gogol-*: use lib.genAttrs instead of manual fold
Date: Fri, 27 Dec 2024 16:27:12 +0000
Message-ID: <368578.patch.67304a067748@nixpkgs.nixlore.dev>
In-Reply-To: <368578@nixpkgs.nixlore.dev>
References: <368578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368578/commits/67304a067748709eaa7de40a6d3bcf0089b3ff34
X-GitHub-Login: mpscholten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 5bfb3c16d44d..ff84591a94ae 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -3102,9 +3102,7 @@ let
     });
   isGogolService = name: lib.hasPrefix "gogol-" name && name != "gogol-core";
   gogolServices = lib.filter isGogolService (lib.attrNames super);
-  gogolServiceOverrides = (lib.foldl' (acc: name:
-    acc // { "${name}" = setGogolSourceRoot "lib/services/${name}" super.${name}; }
-  ) {}) gogolServices;
+  gogolServiceOverrides = (lib.genAttrs gogolServices (name: setGogolSourceRoot "lib/services/${name}" super.${name}));
 in
 {
   gogol-core = assert super.gogol-core.version == "0.5.0"; lib.pipe
