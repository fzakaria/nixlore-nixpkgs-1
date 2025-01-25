From: "Alexandre Esteves" <alexfmpe@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] haskellPackages.jailbreak-cabal: remove override on 9.12
Date: Sat, 25 Jan 2025 01:02:17 +0000
Message-ID: <376556.patch.16a8f98862fe@nixpkgs.nixlore.dev>
In-Reply-To: <376556@nixpkgs.nixlore.dev>
References: <376556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376556/commits/16a8f98862fe558b61b0ee7f86af0a41a8daf46c
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-ghc-9.12.x.nix       | 10 ----------
 1 file changed, 10 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.12.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.12.x.nix
index 288c8525a8cb..6a7d31513dd8 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.12.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.12.x.nix
@@ -57,16 +57,6 @@ self: super: {
   unix = null;
   xhtml = null;
 
-  # Version upgrades
-  jailbreak-cabal = overrideCabal {
-    # Manually update jailbreak-cabal to 1.4.1 (which supports Cabal >= 3.14)
-    # since Hackage bump containing it is tied up in the update to Stackage LTS 23.
-    version = "1.4.1";
-    sha256 = "0q6l608m965s6932xabm7v2kav5cxrihb5qcbrwz0c4xiwrz4l5x";
-
-    revision = null;
-    editedCabalFile = null;
-  } super.jailbreak-cabal;
   htree = doDistribute self.htree_0_2_0_0;
   tagged = doDistribute self.tagged_0_8_9;
 
