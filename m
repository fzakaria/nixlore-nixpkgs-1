From: "Alexandre Esteves" <alexfmpe@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages.crypton(ite): apply argon2 patch only in ghc 9.0.2
Date: Mon, 17 Jun 2024 21:11:42 +0000
Message-ID: <320614.patch.7e6dc38f8d13@nixpkgs.nixlore.dev>
In-Reply-To: <320614@nixpkgs.nixlore.dev>
References: <320614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320614/commits/7e6dc38f8d13d5c2fbe08dd85d4b98d430608a62
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-darwin.nix           | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-darwin.nix b/pkgs/development/haskell-modules/configuration-darwin.nix
index 16e5d2613fb2..38910e9c4fb8 100644
--- a/pkgs/development/haskell-modules/configuration-darwin.nix
+++ b/pkgs/development/haskell-modules/configuration-darwin.nix
@@ -389,9 +389,6 @@ self: super: ({
     '';
   }) super.rio;
 
-  # https://github.com/haskell-crypto/cryptonite/issues/360
-  cryptonite = appendPatch ./patches/cryptonite-remove-argon2.patch super.cryptonite;
-
   # Build segfaults unless `fixity-th` is disabled.
   # https://github.com/tweag/ormolu/issues/927
   ormolu = overrideCabal (drv: {
@@ -404,6 +401,13 @@ self: super: ({
   # https://github.com/NixOS/nixpkgs/issues/149692
   Agda = disableCabalFlag "optimise-heavily" super.Agda;
 
+} // lib.optionalAttrs (pkgs.stdenv.isAarch64 && super.ghc.version == "9.0.2") {
+
+  # https://github.com/haskell-crypto/cryptonite/issues/360
+  # https://github.com/kazu-yamamoto/crypton/issues/35
+  crypton = appendPatch ./patches/cryptonite-remove-argon2.patch super.crypton;
+  cryptonite = appendPatch ./patches/cryptonite-remove-argon2.patch super.cryptonite;
+
 } // lib.optionalAttrs pkgs.stdenv.isx86_64 {  # x86_64-darwin
 
   # tests appear to be failing to link or something:
