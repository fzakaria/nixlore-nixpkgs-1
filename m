From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hercules-ci-cnix-store.nixPackage: nix_2_16 -> nix_2_18
Date: Mon, 12 Feb 2024 20:00:37 +0000
Message-ID: <288372.patch.5f830807debf@nixpkgs.nixlore.dev>
In-Reply-To: <288372@nixpkgs.nixlore.dev>
References: <288372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288372/commits/5f830807debfea7006a01b59e6ab9ec2f918a8e9
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream supports 2.19 and 2.20, but those haven't received as much
real-world testing yet.
---
 pkgs/development/haskell-modules/configuration-nix.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
index c0a2d4c59542..1d7500158f80 100644
--- a/pkgs/development/haskell-modules/configuration-nix.nix
+++ b/pkgs/development/haskell-modules/configuration-nix.nix
@@ -1118,7 +1118,7 @@ self: super: builtins.intersectAttrs super {
   hercules-ci-cnix-store = overrideCabal
     (old: {
       passthru = old.passthru or { } // {
-        nixPackage = pkgs.nixVersions.nix_2_16;
+        nixPackage = pkgs.nixVersions.nix_2_18;
       };
     })
     (super.hercules-ci-cnix-store.override {
