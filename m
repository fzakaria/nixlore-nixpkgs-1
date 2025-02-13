From: "Alexandre Esteves" <alexfmpe@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages: remove version overrides now default
Date: Thu, 13 Feb 2025 21:36:30 +0000
Message-ID: <381865.patch.d1f4990b86f6@nixpkgs.nixlore.dev>
In-Reply-To: <381865@nixpkgs.nixlore.dev>
References: <381865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381865/commits/d1f4990b86f685d77b1ffface2e9cd39b7cbfca9
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/haskell-modules/configuration-ghc-9.12.x.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.12.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.12.x.nix
index bcc254bda498..10ea3661a3aa 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.12.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.12.x.nix
@@ -76,11 +76,6 @@ with haskellLib;
 
   doctest = self.doctest_0_23_0;
 
-  constraints-extras = warnFromVersion "0.4.0.2" (doDistribute self.constraints-extras_0_4_0_2);
-  dependent-sum-template = warnFromVersion "0.2.0.2" (
-    doDistribute self.dependent-sum-template_0_2_0_2
-  );
-  haskell-src-meta = warnFromVersion "0.8.15" (doDistribute self.haskell-src-meta_0_8_15);
   htree = doDistribute self.htree_0_2_0_0;
   tagged = doDistribute self.tagged_0_8_9;
   time-compat = doDistribute (doJailbreak self.time-compat_1_9_8); # too strict lower bound on QuickCheck
