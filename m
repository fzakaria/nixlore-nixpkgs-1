From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] haskell.packages.ghc92.hlint: use 3.6 for ghc-lib 9.6
Date: Tue, 15 Apr 2025 17:04:43 +0000
Message-ID: <398916.patch.4e1d49ba7f1b@nixpkgs.nixlore.dev>
In-Reply-To: <398916@nixpkgs.nixlore.dev>
References: <398916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398916/commits/4e1d49ba7f1bf312bff977b2ef27a11dcc05cc18
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-ghc-9.2.x.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.2.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.2.x.nix
index ad3cec06335e..c3503f2bc152 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.2.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.2.x.nix
@@ -97,8 +97,8 @@ self: super: {
   # Needs to match ghc version
   ghc-tags = doDistribute self.ghc-tags_1_5;
 
-  # For "ghc-lib" flag see https://github.com/haskell/haskell-language-server/issues/3185#issuecomment-1250264515
-  hlint = enableCabalFlag "ghc-lib" super.hlint;
+  # Needs to match ghc-lib
+  hlint = doDistribute self.hlint_3_6_1;
 
   # ghc-lib >= 9.8 and friends no longer build with GHC 9.2 since they require semaphore-compat
   ghc-lib-parser = doDistribute (
