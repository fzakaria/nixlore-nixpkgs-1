From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/12] haskellPackages.tls_2_0_6: remove at 2.0.6
Date: Mon, 27 Jan 2025 13:33:00 +0000
Message-ID: <377308.patch.45a68e9171c3@nixpkgs.nixlore.dev>
In-Reply-To: <377308@nixpkgs.nixlore.dev>
References: <377308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377308/commits/45a68e9171c3df6e33f580e26e18bdb5f204c9d7
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All users of tls == 2.0.* now also support tls == 2.1.* which we use by
default.
---
 .../haskell-modules/configuration-common.nix  |  5 ---
 .../configuration-hackage2nix/main.yaml       |  1 -
 .../haskell-modules/hackage-packages.nix      | 32 -------------------
 3 files changed, 38 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index c95a4024026d..750292a8bb13 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -2046,11 +2046,6 @@ self: super: {
   # https://github.com/faylang/fay/pull/474
   fay = doJailbreak super.fay;
 
-  # Requests version 2 of tls, can be removed once it's the default
-  diohsc = super.diohsc.overrideScope (self: super: {
-    tls = self.tls_2_0_6;
-  });
-
   # Need https://github.com/obsidiansystems/cli-extras/pull/12 and more
   cli-extras = doJailbreak super.cli-extras;
 
diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
index 0fb53e226b39..f333265b74d9 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
@@ -115,7 +115,6 @@ extra-packages:
   - th-desugar == 1.16                  # 2024-06-28: preserve for GHC 9.8
   - singletons-th == 3.3                # 2024-06-28: preserve for GHC 9.8
   - singletons-base == 3.3              # 2024-06-28: preserve for GHC 9.8
-  - tls < 2.1.0                         # 2024-07-19: requested by darcs == 2.18.3
   - extensions == 0.1.0.2               # 2024-10-20: for GHC 9.10/Cabal 3.12
   - network-run == 0.4.0                # 2024-10-20: for GHC 9.10/network == 3.1.*
   - ghc-source-gen < 0.4.6.0            # 2024-12-31: support GHC < 9.0
diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index 13a5bbed8bf5..3bf582ed74d4 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -310490,38 +310490,6 @@ self: {
        license = "(Apache-2.0 OR MPL-2.0)";
      }) {};
 
-  "tls_2_0_6" = callPackage
-    ({ mkDerivation, asn1-encoding, asn1-types, async, base
-     , base16-bytestring, bytestring, cereal, crypton, crypton-x509
-     , crypton-x509-store, crypton-x509-validation, data-default-class
-     , hourglass, hspec, hspec-discover, memory, mtl, network
-     , QuickCheck, serialise, transformers, unix-time
-     }:
-     mkDerivation {
-       pname = "tls";
-       version = "2.0.6";
-       sha256 = "07cznhk0jf2ffkpmq3q9iz9r4zcls8rkh32s3qqwaahp8lnvmsm3";
-       revision = "1";
-       editedCabalFile = "1qklaagllqncdfa31k35iaasaxsq1378cpp8p5hg8h920rrv4z9q";
-       isLibrary = true;
-       isExecutable = true;
-       libraryHaskellDepends = [
-         asn1-encoding asn1-types async base base16-bytestring bytestring
-         cereal crypton crypton-x509 crypton-x509-store
-         crypton-x509-validation data-default-class memory mtl network
-         serialise transformers unix-time
-       ];
-       testHaskellDepends = [
-         asn1-types async base bytestring crypton crypton-x509
-         crypton-x509-validation data-default-class hourglass hspec
-         QuickCheck serialise
-       ];
-       testToolDepends = [ hspec-discover ];
-       description = "TLS protocol native implementation";
-       license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
-     }) {};
-
   "tls" = callPackage
     ({ mkDerivation, asn1-encoding, asn1-types, async, base
      , base16-bytestring, bytestring, cereal, crypton, crypton-x509
