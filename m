From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskell.packages.ghc865Binary.exceptions: fix the eval
Date: Sat, 28 Dec 2024 16:17:22 +0000
Message-ID: <368853.patch.5a26031b28c1@nixpkgs.nixlore.dev>
In-Reply-To: <368853@nixpkgs.nixlore.dev>
References: <368853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368853/commits/5a26031b28c1568f9cf3bd94d31fcbd6f5057b05
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without the change the eval fails as:

    $ nix build --no-link -f. haskell.packages.ghc865Binary.exceptions
    error: attribute 'exceptions_0_10_8' missing
       at pkgs/development/haskell-modules/configuration-ghc-8.6.x.nix:97:16:
           96|   # This became a core library in ghc 8.10., so we don’t have an "exception" attribute anymore.
           97|   exceptions = self.exceptions_0_10_8;
             |                ^
           98|
       Did you mean exceptions_0_10_9?

After the change the attribute builds successfully.
---
 pkgs/development/haskell-modules/configuration-ghc-8.6.x.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-ghc-8.6.x.nix b/pkgs/development/haskell-modules/configuration-ghc-8.6.x.nix
index 512e0a5f1f5c..8d0f1fabb151 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-8.6.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-8.6.x.nix
@@ -94,7 +94,7 @@ self: super: {
   ghc-lib-parser-ex = addBuildDepend self.ghc-lib-parser super.ghc-lib-parser-ex;
 
   # This became a core library in ghc 8.10., so we don’t have an "exception" attribute anymore.
-  exceptions = self.exceptions_0_10_8;
+  exceptions = self.exceptions_0_10_9;
 
   # vector 0.12.2 indroduced doctest checks that don’t work on older compilers
   vector = dontCheck super.vector;
