From: =?utf-8?q?Niklas_Hamb=C3=BCchen?= <mail@nh2.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Improve comments on `haskellPackages` for static builds
Date: Sat, 15 Jun 2024 15:55:21 +0000
Message-ID: <320086.patch.b7e5a1c92bd4@nixpkgs.nixlore.dev>
In-Reply-To: <320086@nixpkgs.nixlore.dev>
References: <320086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320086/commits/b7e5a1c92bd45bcffbf6b3558cc9f314873b428c
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 18 +++++++++++++++---
 1 file changed, 15 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5bab9b00055c..75cf4397e5f7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15877,9 +15877,21 @@ with pkgs;
   haskell = callPackage ./haskell-packages.nix { };
 
   haskellPackages = dontRecurseIntoAttrs
-    # Prefer native-bignum to avoid linking issues with gmp
-    # GHC 9.6 rts can't be built statically with hadrian, so we need to use 9.4
-    # until 9.8 is ready
+    # Prefer `native-bignum` to avoid license issues with `gmp` (which is LGPL).
+    # Technically we could use gmp because I think Nix fulfills the requirements
+    # that it needs to be possible to relink the resulting binary with a changed `gmp`.
+    # However, `native-bignum` is the better default for static builds
+    # since it allows for the static binaries to be distributed independently of Nix
+    # (so the relinking requirement wouldn't be fulfilled necessarily).
+    #
+    # Static builds use older `ghc94` because:
+    # * Originally because GHC 9.6 rts could not be built statically with hadrian.
+    #   That was fixed in https://github.com/NixOS/nixpkgs/pull/317175
+    # * It now needs to be checked whether `ghc96` can be used.
+    #
+    # For the ugprade to `ghc98`, consider:
+    # * "GHC 9.8 TemplateHaskell doesn't work in pkgsStatic"
+    #   https://github.com/NixOS/nixpkgs/issues/275304
     (if stdenv.hostPlatform.isStatic then haskell.packages.native-bignum.ghc94
     # JS backend can't use gmp
     else if stdenv.hostPlatform.isGhcjs then haskell.packages.native-bignum.ghc96
