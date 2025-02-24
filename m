From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ghc: make sure to also use 9.8 if targetPackages is empty
Date: Mon, 24 Feb 2025 17:49:23 +0000
Message-ID: <384822.patch.56ec66c85577@nixpkgs.nixlore.dev>
In-Reply-To: <384822@nixpkgs.nixlore.dev>
References: <384822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384822/commits/56ec66c8557740e047541c05fb6e2f4007453bee
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8b31bc9e76f5..3bf5b64acb6d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6098,8 +6098,8 @@ with pkgs;
     # Use 9.4 for static over broken 9.6
     (if stdenv.targetPlatform.isStatic then haskell.compiler.native-bignum.ghc94
     # JS backend can't use GMP
-    else if stdenv.targetPlatform.isGhcjs then haskell.compiler.native-bignum.ghc96
-    else haskell.compiler.ghc96);
+    else if stdenv.targetPlatform.isGhcjs then haskell.compiler.native-bignum.ghc98
+    else haskell.compiler.ghc98);
 
   alex = haskell.lib.compose.justStaticExecutables haskellPackages.alex;
 
