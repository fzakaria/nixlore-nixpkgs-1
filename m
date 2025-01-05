From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 049/100] haskellPackages.fclabels: mark as broken for GHC >= 9.8
Date: Sun, 05 Jan 2025 01:30:49 +0000
Message-ID: <371032.patch.04c02c77e003@nixpkgs.nixlore.dev>
In-Reply-To: <371032@nixpkgs.nixlore.dev>
References: <371032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371032/commits/04c02c77e003178bc08e348a95133a2456b07c1a
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 64eff372d304..b99e5e069d91 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -531,10 +531,14 @@ self: super: {
   # Tests require older versions of tasty.
   hzk = dontCheck super.hzk;
 
-  # Test suite doesn't compile with 9.6, 9.8
+  # Test suite doesn't compile with 9.6
   # https://github.com/sebastiaanvisser/fclabels/issues/45
+  # Doesn't compile with 9.8 at all
   # https://github.com/sebastiaanvisser/fclabels/issues/46
-  fclabels = dontCheck super.fclabels;
+  fclabels =
+    if lib.versionOlder self.ghc.version "9.8"
+    then dontCheck super.fclabels
+    else dontDistribute (markBroken super.fclabels);
 
   # Tests require a Kafka broker running locally
   haskakafka = dontCheck super.haskakafka;
