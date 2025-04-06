From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] haskellPackages.pandoc: fix tests
Date: Sun, 06 Apr 2025 16:02:48 +0000
Message-ID: <396589.patch.0be2156c315d@nixpkgs.nixlore.dev>
In-Reply-To: <396589@nixpkgs.nixlore.dev>
References: <396589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396589/commits/0be2156c315dc48df05590d8edeeceb4fe76d227
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-common.nix    | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 21b26ea88f0a..6c59d42ea1f4 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -2968,6 +2968,23 @@ self: super:
   # Stackage LTS 23.17 has 0.1.5, which was marked deprecated as it was broken.
   # Can probably be dropped for Stackage LTS >= 23.18
   network-control = doDistribute self.network-control_0_1_6;
+
+  # Needs to match pandoc, see:
+  # https://github.com/jgm/pandoc/commit/97b36ecb7703b434ed4325cc128402a9eb32418d
+  commonmark-pandoc = doDistribute self.commonmark-pandoc_0_2_2_3;
+
+  pandoc = lib.pipe super.pandoc [
+    # Test output changes with newer version of texmath
+    (appendPatch (fetchpatch {
+      url = "https://github.com/jgm/pandoc/commit/e2a0cc9ddaf9e7d35cbd3c76f37e39737a79c2bf.patch";
+      sha256 = "sha256-qA9mfYS/VhWwYbB9yu7wbHwozz3cqequ361PxkbAt08=";
+      includes = [ "test/*" ];
+    }))
+    (appendPatch (fetchpatch {
+      url = "https://github.com/jgm/pandoc/commit/4ba0bac5c118da4da1d44e3bbb38d7c7aef19e3b.patch";
+      sha256 = "sha256-ayRKeCqYKgZVA826xgAXxGhttm0Gx4ZrIRJlFlXPKhw=";
+    }))
+  ];
 }
 // import ./configuration-tensorflow.nix { inherit pkgs haskellLib; } self super
 
