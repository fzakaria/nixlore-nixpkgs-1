From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/2]_haskellPackages.cryptohash-sha256:_disable_tests_on?= =?utf-8?q?_32bit_=F0=9F=91=BB?=
Date: Tue, 29 Apr 2025 23:02:54 +0000
Message-ID: <402925.patch.7b2111480486@nixpkgs.nixlore.dev>
In-Reply-To: <402925@nixpkgs.nixlore.dev>
References: <402925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402925/commits/7b2111480486824acae7a035802d5177d19add64
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From experience, cryptography-related packages are frequently affected
by either incorrectness in GHC or bugs relating to word size on
different architecture, so it's usually bad to disable their test
suites.

In the case of cryptohash-sha256, SHA is used as a point of reference
which doesn't pass its test suite on 32bit, so we can only pray that
cryptohash-sha256 doesn't suffer from a similar problem.
---
 .../development/haskell-modules/configuration-common.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index f17fd3cd1cfb..15aefb6b77c2 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -2302,6 +2302,15 @@ self: super:
   # Overwrite the build cores
   raaz = disableParallelBuilding super.raaz;
 
+  # Test suite uses SHA as a point of comparison which doesn't
+  # succeeds its own test suite on 32bit:
+  # https://github.com/GaloisInc/SHA/issues/16
+  cryptohash-sha256 =
+    if pkgs.stdenv.hostPlatform.is32bit then
+      dontCheck super.cryptohash-sha256
+    else
+      super.cryptohash-sha256;
+
   # https://github.com/andreymulik/sdp/issues/3
   sdp = disableLibraryProfiling super.sdp;
   sdp-binary = disableLibraryProfiling super.sdp-binary;
