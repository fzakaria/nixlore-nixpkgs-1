From: "lucasew" <lucas59356@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] treewide: remove copies of definitions of recurseIntoAttrs
Date: Sun, 22 Dec 2024 23:37:27 +0000
Message-ID: <367489.patch.70f268775b5e@nixpkgs.nixlore.dev>
In-Reply-To: <367489@nixpkgs.nixlore.dev>
References: <367489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367489/commits/70f268775b5ef172995c12da655eaede3cf61d34
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: lucasew <lucas59356@gmail.com>
---
 maintainers/scripts/rebuild-amount.sh | 2 +-
 pkgs/top-level/release-outpaths.nix   | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/maintainers/scripts/rebuild-amount.sh b/maintainers/scripts/rebuild-amount.sh
index 0058e8c04ba0..2606affa40a4 100755
--- a/maintainers/scripts/rebuild-amount.sh
+++ b/maintainers/scripts/rebuild-amount.sh
@@ -48,7 +48,7 @@ nixexpr() {
             { supportedSystems = cfg.systems or [ "x86_64-linux" "x86_64-darwin" ]; };
           cfg = (import $1 {}).config.rebuild-amount or {};
 
-          recurseIntoAttrs = attrs: attrs // { recurseForDerivations = true; };
+          inherit (lib) recurseIntoAttrs;
 
           # hydraJobs leaves recurseForDerivations as empty attrmaps;
           # that would break nix-env and we also need to recurse everywhere.
diff --git a/pkgs/top-level/release-outpaths.nix b/pkgs/top-level/release-outpaths.nix
index 0b70ea631244..82e00e46ff5f 100644
--- a/pkgs/top-level/release-outpaths.nix
+++ b/pkgs/top-level/release-outpaths.nix
@@ -59,7 +59,7 @@ let
           };
         };
       };
-  recurseIntoAttrs = attrs: attrs // { recurseForDerivations = true; };
+  inherit (lib) recurseIntoAttrs;
 
   # hydraJobs leaves recurseForDerivations as empty attrmaps;
   # that would break nix-env and we also need to recurse everywhere.
