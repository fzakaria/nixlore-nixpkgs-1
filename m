From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/47] haskellPackages.hevm: drop obsolete patches
Date: Mon, 30 Dec 2024 12:10:46 +0000
Message-ID: <369373.patch.542c92b9a536@nixpkgs.nixlore.dev>
In-Reply-To: <369373@nixpkgs.nixlore.dev>
References: <369373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369373/commits/542c92b9a536350375e4ab63bced85fdc963736a
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-common.nix      | 15 ---------------
 1 file changed, 15 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 5db3266d1447..9b25bab93e4b 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -2752,21 +2752,6 @@ self: super: {
   # base <4.14
   decimal-literals = doJailbreak super.decimal-literals;
 
-  # 2024-06-22: hevm ghc96 fixes
-  hevm = lib.pipe super.hevm [
-    (appendPatch (fetchpatch {
-      url = "https://github.com/ethereum/hevm/compare/02c072f...hellwolf:hevm:c29d3a7.patch";
-      hash = "sha256-cL26HD77vXsiKqo5G6PXgK0q19MUGMwaNium5x93CBI=";
-    }))
-    (overrideCabal (old: {
-      postPatch = old.postPatch or "" + ''
-        sed -i 's/^ *brick .*,/brick,/' hevm.cabal
-        sed -i 's/^ *vty .*,/vty,/' hevm.cabal
-      '';
-    }))
-    doJailbreak
-  ];
-
   # multiple bounds too strict
   snaplet-sqlite-simple = doJailbreak super.snaplet-sqlite-simple;
 
