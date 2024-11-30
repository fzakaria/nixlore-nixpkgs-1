From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] haskell.compiler.ghcHEAD: bootstrap using GHC 9.10
Date: Sat, 30 Nov 2024 15:32:46 +0000
Message-ID: <360462.patch.cd9a3bedbdad@nixpkgs.nixlore.dev>
In-Reply-To: <360462@nixpkgs.nixlore.dev>
References: <360462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360462/commits/cd9a3bedbdad2fdebba126ad6b1fc453c22573f5
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GHC 9.6 can be used in a pinch, but not to build e.g. a cross compiler.

(cherry picked from commit 4fb0a4a47c6b7fad61c3caaa3937a4e18afeee7e)
---
 pkgs/top-level/haskell-packages.nix | 9 ++-------
 1 file changed, 2 insertions(+), 7 deletions(-)

diff --git a/pkgs/top-level/haskell-packages.nix b/pkgs/top-level/haskell-packages.nix
index b3f6a71d3315..82f5e9d9d4f0 100644
--- a/pkgs/top-level/haskell-packages.nix
+++ b/pkgs/top-level/haskell-packages.nix
@@ -429,13 +429,8 @@ in {
     ghc910 = compiler.ghc9101;
     ghcHEAD = callPackage ../development/compilers/ghc/head.nix {
       bootPkgs =
-        # For GHC 9.6 no armv7l bindists are available.
-        if stdenv.buildPlatform.isAarch32 then
-          bb.packages.ghc963
-        else if stdenv.buildPlatform.isPower64 && stdenv.buildPlatform.isLittleEndian then
-          bb.packages.ghc963
-        else
-          bb.packages.ghc963Binary;
+        # No suitable bindist packaged yet
+        bb.packages.ghc9101;
       inherit (buildPackages.python3Packages) sphinx;
       # Need to use apple's patched xattr until
       # https://github.com/xattr/xattr/issues/44 and
