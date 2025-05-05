From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 47/54] haskell.packages.ghc9102.ghc-lib*: allow ghc-prim == 0.12.0
Date: Mon, 05 May 2025 12:41:04 +0000
Message-ID: <404362.patch.e68cfdab68d4@nixpkgs.nixlore.dev>
In-Reply-To: <404362@nixpkgs.nixlore.dev>
References: <404362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404362/commits/e68cfdab68d49b90d2bf43288914cabebe849305
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/haskell-modules/configuration-ghc-9.10.x.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.10.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.10.x.nix
index 0c7ec2f79ec0..dcfa3b8859c0 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.10.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.10.x.nix
@@ -67,8 +67,9 @@ self: super: {
   # 2025-04-09: jailbreak to allow hedgehog >= 1.5, hspec-hedgehog >=0.2
   extensions = doJailbreak (doDistribute self.extensions_0_1_0_2);
   fourmolu = doDistribute self.fourmolu_0_16_0_0;
-  ghc-lib = doDistribute self.ghc-lib_9_10_2_20250503;
-  ghc-lib-parser = doDistribute self.ghc-lib-parser_9_10_2_20250503;
+  # https://github.com/digital-asset/ghc-lib/issues/600
+  ghc-lib = doDistribute (doJailbreak self.ghc-lib_9_10_2_20250503);
+  ghc-lib-parser = doDistribute (doJailbreak self.ghc-lib-parser_9_10_2_20250503);
   ghc-lib-parser-ex = doDistribute self.ghc-lib-parser-ex_9_10_0_0;
   htree = doDistribute self.htree_0_2_0_0;
   ormolu = doDistribute self.ormolu_0_7_7_0;
