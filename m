From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] all-packages: pin GHC 9.6 for i686
Date: Sun, 27 Apr 2025 22:00:24 +0000
Message-ID: <402380.patch.8007ebd4451d@nixpkgs.nixlore.dev>
In-Reply-To: <402380@nixpkgs.nixlore.dev>
References: <402380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402380/commits/8007ebd4451d8e3316a97f8fb2f0f820d8ca4a61
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

9.8.4 contains a very bad ICE that is triggered on i686 only
---
 pkgs/top-level/all-packages.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b64abd1fa26b..3f5d80a65715 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5900,6 +5900,10 @@ with pkgs;
         # JS backend can't use gmp
         else if stdenv.hostPlatform.isGhcjs then
           haskell.packages.native-bignum.ghc98
+        # ICEs horribly on i686, see https://gitlab.haskell.org/ghc/ghc/-/issues/25904
+        # FIXME: remove when fixed
+        else if stdenv.hostPlatform.isi686 then
+          haskell.packages.ghc96
         else
           haskell.packages.ghc98
       )
@@ -5925,6 +5929,10 @@ with pkgs;
       # JS backend can't use GMP
       else if stdenv.targetPlatform.isGhcjs then
         haskell.compiler.native-bignum.ghc98
+      # ICEs horribly on i686, see https://gitlab.haskell.org/ghc/ghc/-/issues/25904
+      # FIXME: remove when fixed
+      else if stdenv.hostPlatform.isi686 then
+        haskell.compiler.ghc96
       else
         haskell.compiler.ghc98
     );
