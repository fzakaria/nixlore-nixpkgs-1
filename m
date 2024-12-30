From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/47] haskell.packages.ghc910: bump upgrades to their latest hackage rel.
Date: Mon, 30 Dec 2024 12:10:28 +0000
Message-ID: <369373.patch.87d2c80f2834@nixpkgs.nixlore.dev>
In-Reply-To: <369373@nixpkgs.nixlore.dev>
References: <369373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369373/commits/87d2c80f283480413a3602cbfc7bd5805ae6ab82
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We should monitor time-manager since that's a breaking update according
to PVP.
---
 .../haskell-modules/configuration-ghc-9.10.x.nix       | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.10.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.10.x.nix
index 65f08ed1b413..6383491b6cd9 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.10.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.10.x.nix
@@ -62,7 +62,7 @@ self: super: {
   # already made the relevant changes.
   aeson = doDistribute self.aeson_2_2_3_0;
   attoparsec-aeson = doDistribute self.attoparsec-aeson_2_2_2_0;
-  auto-update = super.auto-update_0_2_2;
+  auto-update = doDistribute self.auto-update_0_2_6;
   dependent-sum-template = doJailbreak self.dependent-sum-template_0_2_0_1; # template-haskell < 2.22
   extensions = doDistribute self.extensions_0_1_0_2;
   fourmolu = doDistribute self.fourmolu_0_16_2_0;
@@ -70,7 +70,7 @@ self: super: {
   integer-conversion = doDistribute self.integer-conversion_0_1_1;
   ghc-lib-parser = doDistribute self.ghc-lib-parser_9_10_1_20241103;
   ghc-lib-parser-ex = doDistribute self.ghc-lib-parser-ex_9_10_0_0;
-  http2 = doDistribute self.http2_5_3_5;
+  http2 = doDistribute self.http2_5_3_9;
   http-semantics = doDistribute self.http-semantics_0_3_0;
   lens = doDistribute self.lens_5_3_2;
   lukko = doDistribute self.lukko_0_1_2;
@@ -83,10 +83,10 @@ self: super: {
   rerebase = doDistribute self.rerebase_1_21_1;
   scientific = doDistribute self.scientific_0_3_8_0;
   semirings = doDistribute self.semirings_0_7;
-  time-manager = super.time-manager_0_1_1;
-  th-abstraction = doDistribute self.th-abstraction_0_7_0_0;
+  time-manager = doDistribute self.time-manager_0_2_2;
+  th-abstraction = doDistribute self.th-abstraction_0_7_1_0;
   uuid-types = doDistribute self.uuid-types_1_0_6;
-  warp = pkgs.haskell.lib.dontCheck super.warp_3_4_4; # test suite assumes it can freely call curl
+  warp = pkgs.haskell.lib.dontCheck super.warp_3_4_7; # test suite assumes it can freely call curl
 
   # A given major version of ghc-exactprint only supports one version of GHC.
   ghc-exactprint = doDistribute self.ghc-exactprint_1_9_0_0;
