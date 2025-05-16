From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] haskell.packages.ghc910.git-annex: test on Hydra
Date: Fri, 16 May 2025 13:11:14 +0000
Message-ID: <407622.patch.d4bdda7a598f@nixpkgs.nixlore.dev>
In-Reply-To: <407622@nixpkgs.nixlore.dev>
References: <407622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407622/commits/d4bdda7a598fd03e3c2606ceffd23e0ef4523a8b
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd like to keep this job until we upgrade to the next Stackage LTS
version, so we know that it's possible to build git-annex without
filepath-bytestring.
---
 pkgs/top-level/release-haskell.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/top-level/release-haskell.nix b/pkgs/top-level/release-haskell.nix
index 3ad70a5dc177..ad737ea57108 100644
--- a/pkgs/top-level/release-haskell.nix
+++ b/pkgs/top-level/release-haskell.nix
@@ -579,6 +579,11 @@ let
       cabal2nix = released;
       cabal2nix-unstable = released;
       funcmp = released;
+      git-annex = [
+        # for 9.10, test that using filepath (instead of filepath-bytestring) works.
+        compilerNames.ghc9101
+        compilerNames.ghc9102
+      ];
       haskell-language-server = lib.subtractLists [
         # Support ceased as of 2.3.0.0
         compilerNames.ghc8107
