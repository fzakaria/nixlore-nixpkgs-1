From: "Silvan Mosberger" <silvan.mosberger@moduscreate.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages.{changelog-d,dconf2nix}: Propagate maintainers
Date: Fri, 27 Nov 2026 11:54:32 +0000
Message-ID: <594070.patch.ff1d73e2a7b8@nixpkgs.nixlore.dev>
In-Reply-To: <594070@nixpkgs.nixlore.dev>
References: <594070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594070/commits/ff1d73e2a7b8b3ec82c56f7eafcb61385a89b88a
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/changelog-d/package.nix                  | 1 -
 .../development/haskell-modules/non-hackage-packages.nix | 8 ++++++--
 pkgs/development/tools/haskell/dconf2nix/default.nix     | 9 +--------
 3 files changed, 7 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/ch/changelog-d/package.nix b/pkgs/by-name/ch/changelog-d/package.nix
index b9ad1fb887ff..a439247a1bc4 100644
--- a/pkgs/by-name/ch/changelog-d/package.nix
+++ b/pkgs/by-name/ch/changelog-d/package.nix
@@ -24,7 +24,6 @@ let
 
     meta = oldAttrs.meta // {
       homepage = "https://codeberg.org/fgaz/changelog-d";
-      maintainers = [ lib.maintainers.roberth ];
     };
 
   };
diff --git a/pkgs/development/haskell-modules/non-hackage-packages.nix b/pkgs/development/haskell-modules/non-hackage-packages.nix
index c976743b3b6b..e79fc397b49a 100644
--- a/pkgs/development/haskell-modules/non-hackage-packages.nix
+++ b/pkgs/development/haskell-modules/non-hackage-packages.nix
@@ -22,9 +22,13 @@ in
 self: super:
 {
 
-  changelog-d = self.callPackage ../misc/haskell/changelog-d { };
+  changelog-d = haskellLib.overrideCabal (oldAttrs: {
+    maintainers = (oldAttrs.maintainers or [ ]) ++ [ lib.maintainers.roberth ];
+  }) (self.callPackage ../misc/haskell/changelog-d { });
 
-  dconf2nix = self.callPackage ../tools/haskell/dconf2nix/dconf2nix.nix { };
+  dconf2nix = haskellLib.overrideCabal (oldAttrs: {
+    maintainers = (oldAttrs.maintainers or [ ]) ++ [ lib.maintainers.jtojnar ];
+  }) (self.callPackage ../tools/haskell/dconf2nix/dconf2nix.nix { });
 
   # Used by maintainers/scripts/regenerate-hackage-packages.sh, and generated
   # from the latest master instead of the current version on Hackage.
diff --git a/pkgs/development/tools/haskell/dconf2nix/default.nix b/pkgs/development/tools/haskell/dconf2nix/default.nix
index dc07938f5d59..2cdd2e41ef43 100644
--- a/pkgs/development/tools/haskell/dconf2nix/default.nix
+++ b/pkgs/development/tools/haskell/dconf2nix/default.nix
@@ -1,18 +1,11 @@
 {
   haskell,
   haskellPackages,
-  lib,
   runCommand,
 }:
 
 let
-  dconf2nix = haskell.lib.compose.justStaticExecutables (
-    haskell.lib.compose.overrideCabal (oldAttrs: {
-      maintainers = (oldAttrs.maintainers or [ ]) ++ [
-        lib.maintainers.gvolpe
-      ];
-    }) haskellPackages.dconf2nix
-  );
+  dconf2nix = haskell.lib.compose.justStaticExecutables haskellPackages.dconf2nix;
 in
 
 dconf2nix.overrideAttrs (oldAttrs: {
