From: "Alexandre Esteves" <alexfmpe@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages.stm-hamt: remove patch
Date: Wed, 09 Apr 2025 16:12:37 +0000
Message-ID: <397407.patch.b08d485ae6a7@nixpkgs.nixlore.dev>
In-Reply-To: <397407@nixpkgs.nixlore.dev>
References: <397407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397407/commits/b08d485ae6a70477ce4a40a5ff37f0ed19e1b6f1
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index d3b38e617252..f7d8a2f2b2fa 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -2583,12 +2583,6 @@ self: super:
     excludes = [ "*.cabal" ];
   }) super.primitive-unlifted;
 
-  # Support tasty-quickcheck 0.11: https://github.com/nikita-volkov/stm-hamt/pull/9
-  stm-hamt = appendPatch (fetchpatch {
-    url = "https://github.com/nikita-volkov/stm-hamt/commit/4f094ab328606ce7ab8592604cc7fc72eebe6b01.patch";
-    sha256 = "sha256-y6/hK18YveyPhRtvrGvJ+Ho4fKoAeD7efXgkusyWfug=";
-  }) super.stm-hamt;
-
   # composite-aeson <0.8, composite-base <0.8
   compdoc = doJailbreak super.compdoc;
 
