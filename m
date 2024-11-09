From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "haskell.compiler.ghc98: 9.8.3 -> 9.8.2"
Date: Sat, 09 Nov 2024 15:08:50 +0000
Message-ID: <354789.patch.1522321fb7f7@nixpkgs.nixlore.dev>
In-Reply-To: <354789@nixpkgs.nixlore.dev>
References: <354789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354789/commits/1522321fb7f7af3c6e7721dc28ac8d9b23a7737a
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit cb703b406f7bb2d773438f05f2d802ee66caba7d.

HLS now works, so use of 9.8.3 should be (mostly) okay. I'd expect a few
regressions to remain due to deepseq, though.
---
 pkgs/top-level/haskell-packages.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/haskell-packages.nix b/pkgs/top-level/haskell-packages.nix
index b3f6a71d3315..865547e00228 100644
--- a/pkgs/top-level/haskell-packages.nix
+++ b/pkgs/top-level/haskell-packages.nix
@@ -400,7 +400,7 @@ in {
       buildTargetLlvmPackages = pkgsBuildTarget.llvmPackages_15;
       llvmPackages = pkgs.llvmPackages_15;
     };
-    ghc98 = compiler.ghc982; # HLS doesn't work yet with 9.8.3
+    ghc98 = compiler.ghc983;
     ghc9101 = callPackage ../development/compilers/ghc/9.10.1.nix {
       bootPkgs =
         # For GHC 9.6 no armv7l bindists are available.
@@ -594,7 +594,7 @@ in {
       ghc = bh.compiler.ghc983;
       compilerConfig = callPackage ../development/haskell-modules/configuration-ghc-9.8.x.nix { };
     };
-    ghc98 = packages.ghc982; # HLS doesn't work yet with 9.8.3
+    ghc98 = packages.ghc983;
     ghc9101 = callPackage ../development/haskell-modules {
       buildHaskellPackages = bh.packages.ghc9101;
       ghc = bh.compiler.ghc9101;
