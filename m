From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] haskell.compiler.ghcHEAD: bootstrap using GHC 9.10
Date: Sat, 30 Nov 2024 17:38:09 +0000
Message-ID: <360499.patch.bde0bc80d642@nixpkgs.nixlore.dev>
In-Reply-To: <360499@nixpkgs.nixlore.dev>
References: <360499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360499/commits/bde0bc80d642e0203bd86b61177b4e4957cdb1e8
X-GitHub-Login: sternenseemann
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
