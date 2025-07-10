From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 35/87] haskellPackages.servant-client: drop released patch
Date: Thu, 10 Jul 2025 21:34:32 +0000
Message-ID: <424162.patch.e84623d33450@nixpkgs.nixlore.dev>
In-Reply-To: <424162@nixpkgs.nixlore.dev>
References: <424162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424162/commits/e84623d33450a46eebc2b0ccdafef9d1e7f443cf
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-common.nix  | 25 -------------------
 1 file changed, 25 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index e75bc394513f..bdda52f5af58 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -1576,31 +1576,6 @@ with haskellLib;
     })
   ] super.servant-routes;
 
-  # Fix test suite with text >= 2.1.2
-  servant-client =
-    appendPatches
-      [
-        (pkgs.fetchpatch {
-          name = "servant-client-text-2.1.2.patch";
-          url = "https://github.com/haskell-servant/servant/commit/9cda0cfb356a01ad402ee949e0b0d5c0494eace2.patch";
-          sha256 = "19vpn7h108wra9b84r642zxg0mii66rq4vjbqhi7ackkdb0mx9yn";
-          relative = "servant-client";
-          # patch to servant-client.cabal doesn't apply on 0.20.2
-          includes = [ "README.md" ];
-        })
-      ]
-      (
-        overrideCabal (drv: {
-          postPatch =
-            super.postPatch or ""
-            + ''
-              # Restore the symlink (to the file we patch) which becomes a regular file
-              # in the hackage tarball
-              ln -sf README.md README.lhs
-            '';
-        }) super.servant-client
-      );
-
   # it wants to build a statically linked binary by default
   hledger-flow = overrideCabal (drv: {
     postPatch =
