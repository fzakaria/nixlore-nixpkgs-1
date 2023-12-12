From: "Fiona Zhao" <fiona.zyue@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/48] Jailbreak `primitive-unlifted` for GHC 9.8.1
Date: Tue, 12 Dec 2023 04:42:39 +0000
Message-ID: <273710.patch.630f48075fa0@nixpkgs.nixlore.dev>
In-Reply-To: <273710@nixpkgs.nixlore.dev>
References: <273710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273710/commits/630f48075fa045dce05cf9dd6dd2929da937dc53
X-GitHub-Login: moonshxne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix
index eeffe2b4bd7a..a147af945d6f 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix
@@ -75,7 +75,7 @@ self: super: {
   ChasingBottoms = dontCheck (doJailbreak super.ChasingBottoms); # base >=4.2 && <4.19
 
   # https://github.com/obsidiansystems/commutative-semigroups/issues/13
-  commutative-semigroups = doJailbreak super.commutative-semigroups;
+  commutative-semigroups = doJailbreak super.commutative-semigroups; # base >=4.6 && <4.19
 
   dates = doJailbreak super.dates; # base >=4.9 && <4.16
 
@@ -106,6 +106,9 @@ self: super: {
 
   newtype-generics = doJailbreak super.newtype-generics; # base >=4.9 && <4.19
 
+  # https://github.com/haskell-primitive/primitive-unlifted/issues/39
+  primitive-unlifted = doJailbreak super.primitive-unlifted; # bytestring >=0.10.8.2 && <0.12
+
   retrie = doJailbreak super.retrie; # base >=4.11 && <4.18, bytestring >=0.10.8 && <0.12
 
   wl-pprint-extras = doJailbreak super.wl-pprint-extras; # containers >=0.4 && <0.6 is too tight; https://github.com/ekmett/wl-pprint-extras/issues/17
