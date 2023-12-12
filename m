From: "Fiona Zhao" <fiona.zyue@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/48] Jailbreak `retrie` and other package overrides to build HLS
Date: Tue, 12 Dec 2023 04:42:31 +0000
Message-ID: <273710.patch.4ae8de21f644@nixpkgs.nixlore.dev>
In-Reply-To: <273710@nixpkgs.nixlore.dev>
References: <273710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273710/commits/4ae8de21f644bc884cd575351749a7724475846d
X-GitHub-Login: moonshxne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix
index 04b1e46f60c4..c2da685a8385 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix
@@ -58,6 +58,7 @@ self: super: {
   ghc-lib = super.ghc-lib_9_8_1_20231121;
   ghc-lib-parser = super.ghc-lib-parser_9_8_1_20231121;
   github = super.github_0_29;
+  hedgehog = super.hedgehog_1_4;
   hspec = super.hspec_2_11_7;
   hspec-core = super.hspec-core_2_11_7;
   hspec-discover = super.hspec-discover_2_11_7;
@@ -94,5 +95,7 @@ self: super: {
 
   newtype-generics = doJailbreak super.newtype-generics; # base >=4.9 && <4.19
 
+  retrie = doJailbreak super.retrie; # base >=4.11 && <4.18, bytestring >=0.10.8 && <0.12
+
   wl-pprint-extras = doJailbreak super.wl-pprint-extras; # containers >=0.4 && <0.6 is too tight; https://github.com/ekmett/wl-pprint-extras/issues/17
 }
