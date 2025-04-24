From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 018/100] haskell.packages.ghc9122.Cabal_3_10_3_0: don't test on Hydra
Date: Thu, 24 Apr 2025 19:01:09 +0000
Message-ID: <401526.patch.d1ee9cab8f86@nixpkgs.nixlore.dev>
In-Reply-To: <401526@nixpkgs.nixlore.dev>
References: <401526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401526/commits/d1ee9cab8f86a4295d66fd1dd26912d75ea84a3d
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not very important anymore and no longer works with the core pkg version
of time shipped with >= 9.12.
---
 pkgs/top-level/release-haskell.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/release-haskell.nix b/pkgs/top-level/release-haskell.nix
index ac8569574888..ab2f2a23916d 100644
--- a/pkgs/top-level/release-haskell.nix
+++ b/pkgs/top-level/release-haskell.nix
@@ -568,7 +568,11 @@ let
         compilerNames.ghc947
         compilerNames.ghc948
       ] released;
-      Cabal_3_10_3_0 = released;
+      Cabal_3_10_3_0 = lib.subtractLists [
+        # time < 1.13 conflicts with time == 1.14.*
+        compilerNames.ghc9121
+        compilerNames.ghc9122
+      ] released;
       Cabal_3_12_1_0 = released;
       Cabal_3_14_1_1 = released;
       cabal2nix = released;
