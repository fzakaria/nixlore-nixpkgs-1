From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskell.packages.ghc9101: remove all references to removed attrs
Date: Wed, 08 Jan 2025 21:39:19 +0000
Message-ID: <372229.patch.39c3e00d8024@nixpkgs.nixlore.dev>
In-Reply-To: <372229@nixpkgs.nixlore.dev>
References: <372229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372229/commits/39c3e00d8024112c35b87e631461d0863ad93ae0
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Stackage LTS 23 uses the versions that have been “removed” here by
default.

WARNING: Builds are untested, so the package still may or may not be
broken.
---
 .../configuration-ghc-9.10.x.nix              | 25 +------------------
 1 file changed, 1 insertion(+), 24 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.10.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.10.x.nix
index a821e9fb1476..68609f9294fa 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.10.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.10.x.nix
@@ -60,35 +60,13 @@ self: super: {
 
   # Upgrade to accommodate new core library versions, where the authors have
   # already made the relevant changes.
-  aeson = doDistribute self.aeson_2_2_3_0;
-  attoparsec-aeson = doDistribute self.attoparsec-aeson_2_2_2_0;
-  auto-update = doDistribute self.auto-update_0_2_6;
-  dependent-sum-template = doJailbreak self.dependent-sum-template_0_2_0_1; # template-haskell < 2.22
   extensions = doDistribute self.extensions_0_1_0_2;
   fourmolu = doDistribute self.fourmolu_0_16_2_0;
-  hashable = doDistribute self.hashable_1_4_7_0;
-  integer-conversion = doDistribute self.integer-conversion_0_1_1;
   ghc-lib = doDistribute self.ghc-lib_9_10_1_20250103;
   ghc-lib-parser = doDistribute self.ghc-lib-parser_9_10_1_20250103;
   ghc-lib-parser-ex = doDistribute self.ghc-lib-parser-ex_9_10_0_0;
-  http2 = doDistribute self.http2_5_3_9;
-  http-semantics = doDistribute self.http-semantics_0_3_0;
   htree = doDistribute self.htree_0_2_0_0;
-  lens = doDistribute self.lens_5_3_2;
-  lukko = doDistribute self.lukko_0_1_2;
-  network-control = super.network-control_0_1_3;
-  network-run = super.network-run_0_4_0;
   ormolu = doDistribute self.ormolu_0_7_7_0;
-  primitive = doDistribute self.primitive_0_9_0_0;
-  quickcheck-instances = doDistribute self.quickcheck-instances_0_3_32;
-  rebase = doDistribute self.rebase_1_21_1;
-  rerebase = doDistribute self.rerebase_1_21_1;
-  scientific = doDistribute self.scientific_0_3_8_0;
-  semirings = doDistribute self.semirings_0_7;
-  time-manager = doDistribute self.time-manager_0_2_2;
-  th-abstraction = doDistribute self.th-abstraction_0_7_1_0;
-  uuid-types = doDistribute self.uuid-types_1_0_6;
-  warp = pkgs.haskell.lib.dontCheck super.warp_3_4_7; # test suite assumes it can freely call curl
 
   # A given major version of ghc-exactprint only supports one version of GHC.
   ghc-exactprint = doDistribute self.ghc-exactprint_1_9_0_0;
@@ -116,7 +94,7 @@ self: super: {
 
   bitvec = doJailbreak super.bitvec; # primitive <0.9
 
-  hashable_1_4_7_0 = doJailbreak super.hashable_1_4_7_0; # relax bounds for QuickCheck, tasty, and tasty-quickcheck
+  hashable = doJailbreak super.hashable; # relax bounds for QuickCheck, tasty, and tasty-quickcheck
   hashable_1_5_0_0 = doJailbreak super.hashable_1_5_0_0; # relax bounds for QuickCheck, tasty, and tasty-quickcheck
 
   broadcast-chan = doJailbreak super.broadcast-chan; # base <4.19  https://github.com/merijn/broadcast-chan/pull/19
@@ -126,7 +104,6 @@ self: super: {
   #
   call-stack = dontCheck super.call-stack; # https://github.com/sol/call-stack/issues/19
   lifted-base = dontCheck super.lifted-base; # doesn't compile with transformers ==0.6.*
-  lukko_0_1_2 = dontCheck super.lukko_0_1_2; # doesn't compile with tasty ==1.4.*
   resolv = dontCheck super.resolv; # doesn't compile with filepath ==1.5.*
   primitive-unlifted = dontCheck super.primitive-unlifted; # doesn't compile with primitive ==0.9.*
   bsb-http-chunked = pkgs.haskell.lib.dontCheck super.bsb-http-chunked; # https://github.com/sjakobi/bsb-http-chunked/issues/45
