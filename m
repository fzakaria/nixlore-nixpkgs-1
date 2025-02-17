From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages.text-icu: disable test(s) broken by icu >= 76
Date: Mon, 17 Feb 2025 20:07:23 +0000
Message-ID: <382913.patch.bd952b210a29@nixpkgs.nixlore.dev>
In-Reply-To: <382913@nixpkgs.nixlore.dev>
References: <382913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382913/commits/bd952b210a293ca98a7876cb9e3c298c6e111484
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Output changed from GMT+1 to MEZ in one case, I think we can safely
ignore that.
---
 .../development/haskell-modules/configuration-common.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 25016b493040..3f705c5c520e 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -1951,6 +1951,15 @@ self: super: {
   };
   hspec-core_2_7_10 = doJailbreak (dontCheck super.hspec-core_2_7_10);
 
+  # Disable test cases that were broken by insignificant changes in icu 76
+  # https://github.com/haskell/text-icu/issues/108
+  text-icu = overrideCabal (drv: {
+    testFlags = drv.testFlags or [ ] ++ [
+      "-t"
+      "!Test cases"
+    ];
+  }) super.text-icu;
+
   # waiting for aeson bump
   servant-swagger-ui-core = doJailbreak super.servant-swagger-ui-core;
 
