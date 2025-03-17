From: "Alexandre Esteves" <alexfmpe@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages: make extra build with ghc 9.12
Date: Mon, 17 Mar 2025 22:10:50 +0000
Message-ID: <390788.patch.c8ff27807ad6@nixpkgs.nixlore.dev>
In-Reply-To: <390788@nixpkgs.nixlore.dev>
References: <390788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390788/commits/c8ff27807ad6e990dd7da7e0808d9739ed2b2d32
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-ghc-9.12.x.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.12.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.12.x.nix
index ebc4f7a40491..921a029525ec 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.12.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.12.x.nix
@@ -79,6 +79,7 @@ with haskellLib;
 
   doctest = self.doctest_0_23_0;
 
+  extra = doDistribute self.extra_1_8; # compatible with base 4.21
   htree = doDistribute self.htree_0_2_0_0;
   tagged = doDistribute self.tagged_0_8_9;
   time-compat = doDistribute (doJailbreak self.time-compat_1_9_8); # too strict lower bound on QuickCheck
