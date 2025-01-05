From: "Alexandre Esteves" <alexfmpe@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 009/100] haskellPackages.natural-transformation: allow tasty-quickcheck 0.11
Date: Sun, 05 Jan 2025 01:30:09 +0000
Message-ID: <371032.patch.2c2ccd22f04a@nixpkgs.nixlore.dev>
In-Reply-To: <371032@nixpkgs.nixlore.dev>
References: <371032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371032/commits/2c2ccd22f04a4c38939ede5ac04188fd595a7988
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 187830c97894..865dddfb0e67 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -2427,6 +2427,12 @@ self: super: {
     sha256 = "sha256-y6/hK18YveyPhRtvrGvJ+Ho4fKoAeD7efXgkusyWfug=";
   }) super.stm-hamt;
 
+  # Support tasty-quickcheck 0.11: https://github.com/ku-fpg/natural-transformation/pull/16
+  natural-transformation = appendPatch (fetchpatch {
+    url = "https://github.com/ku-fpg/natural-transformation/commit/12dac8789c775a9cdbb36e702b36eb347a6f8b43.patch";
+    sha256 = "sha256-7BLdVZ+2mCug0tvgftzolAwfwwrtGkWHF3gHuojQgvM=";
+  }) super.natural-transformation;
+
   # composite-aeson <0.8, composite-base <0.8
   compdoc = doJailbreak super.compdoc;
 
