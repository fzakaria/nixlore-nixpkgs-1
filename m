From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] pkgsStatic.haskellPackages.hashable: disable checks
Date: Sun, 15 Sep 2024 16:02:41 +0000
Message-ID: <342094.patch.7cd3f1c942fa@nixpkgs.nixlore.dev>
In-Reply-To: <342094@nixpkgs.nixlore.dev>
References: <342094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342094/commits/7cd3f1c942fa13e65f47f74e74c2c356e32c5422
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index b2f626a022fc..0d207082142a 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -2261,6 +2261,13 @@ self: super: {
   # Too strict bound on hspec (<2.11)
   utf8-light = doJailbreak super.utf8-light;
 
+  # Fails to build in pkgsStatic with:
+  #  Preprocessing test suite 'hashable-tests' for hashable-1.4.4.0..
+  #  Mmap.hsc: In function ‘_hsc2hs_test13’:
+  #  Mmap.hsc:54:20: error: storage size of ‘test_array’ isn’t constant
+  #  compilation failed
+  hashable = dontCheckIf pkgs.stdenv.hostPlatform.isStatic super.hashable;
+
   # BSON defaults to requiring network instead of network-bsd which is
   # required nowadays: https://github.com/mongodb-haskell/bson/issues/26
   bson = appendConfigureFlag "-f-_old_network" (super.bson.override {
