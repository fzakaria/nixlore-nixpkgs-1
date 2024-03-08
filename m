From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages.hercules-ci-agent: Fix eval
Date: Fri, 08 Mar 2024 04:24:45 +0000
Message-ID: <294212.patch.adc4440647dc@nixpkgs.nixlore.dev>
In-Reply-To: <294212@nixpkgs.nixlore.dev>
References: <294212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294212/commits/adc4440647dca88eda6b2ff05d8a8ee0ce6b9c25
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-nix.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
index 6f30e27f25d1..d7c9706d9b70 100644
--- a/pkgs/development/haskell-modules/configuration-nix.nix
+++ b/pkgs/development/haskell-modules/configuration-nix.nix
@@ -1119,7 +1119,7 @@ self: super: builtins.intersectAttrs super {
   hercules-ci-cnix-store = overrideCabal
     (old: {
       passthru = old.passthru or { } // {
-        nixPackage = self.hercules-ci-cnix-store-nix;
+        nixPackage = self.hercules-ci-cnix-store-nix or pkgs.nix;
       };
     })
     (super.hercules-ci-cnix-store.override {
