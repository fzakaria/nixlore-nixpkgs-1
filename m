From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] haskell.compiler.ghcHEAD: bootstrap using GHC 9.10
Date: Fri, 08 Nov 2024 23:52:17 +0000
Message-ID: <354640.patch.1e4c1ca614c1@nixpkgs.nixlore.dev>
In-Reply-To: <354640@nixpkgs.nixlore.dev>
References: <354640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354640/commits/1e4c1ca614c1eb773974b569f24f397c6e8e4d57
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GHC 9.6 can be used in a pinch, but not to build e.g. a cross compiler.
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
