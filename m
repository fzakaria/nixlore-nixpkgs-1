From: "Alexandre Esteves" <alexfmpe@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] haskellPackages.reflex: re-enable tests
Date: Sat, 11 Jan 2025 22:35:04 +0000
Message-ID: <373056.patch.aa12f819f233@nixpkgs.nixlore.dev>
In-Reply-To: <373056@nixpkgs.nixlore.dev>
References: <373056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373056/commits/aa12f819f233ed217c5fbb03431f9796b554a5f3
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 5394c2f3bde5..5b559dc7c09e 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -1854,9 +1854,7 @@ self: super: {
   # https://github.com/adnelson/semver-range/issues/15
   semver-range = dontCheck super.semver-range;
 
-  # 2022-06-19: Disable checks because of https://github.com/reflex-frp/reflex/issues/475
   reflex = lib.pipe super.reflex [
-    dontCheck
     doJailbreak
     # Until hackage release has https://github.com/reflex-frp/reflex/pull/517
     (overrideCabal (drv: {
