From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 051/100] ghc: make sure to also use 9.8 if targetPackages is empty
Date: Sun, 05 Jan 2025 01:30:51 +0000
Message-ID: <371032.patch.0095736cc132@nixpkgs.nixlore.dev>
In-Reply-To: <371032@nixpkgs.nixlore.dev>
References: <371032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371032/commits/0095736cc132f1eaca0832c6c507cfee123fc0f8
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 34d4f887d201..9866b098f9fc 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6097,8 +6097,8 @@ with pkgs;
     # Use 9.4 for static over broken 9.6
     (if stdenv.targetPlatform.isStatic then haskell.compiler.native-bignum.ghc94
     # JS backend can't use GMP
-    else if stdenv.targetPlatform.isGhcjs then haskell.compiler.native-bignum.ghc96
-    else haskell.compiler.ghc96);
+    else if stdenv.targetPlatform.isGhcjs then haskell.compiler.native-bignum.ghc98
+    else haskell.compiler.ghc98);
 
   alex = haskell.lib.compose.justStaticExecutables haskellPackages.alex;
 
