From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/47] jacinda: build with happy-2.1.3
Date: Mon, 30 Dec 2024 12:10:31 +0000
Message-ID: <369373.patch.628a40319abf@nixpkgs.nixlore.dev>
In-Reply-To: <369373@nixpkgs.nixlore.dev>
References: <369373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369373/commits/628a40319abfb54a5041e6af7dfe947c0bccd2b8
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 2 +-
 pkgs/development/haskell-modules/configuration-nix.nix    | 4 ++--
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 24196f1fcd60..1092591c4865 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -169,7 +169,7 @@ self: super: {
   # jacinda needs latest version of alex and happy
   jacinda = super.jacinda.override {
     alex = self.alex_3_5_1_0;
-    happy = self.happy_2_1_2;
+    happy = self.happy_2_1_3;
   };
 
   # 2024-07-09: rhine 1.4.* needs newer monad-schedule than stackage (and is only consumer)
diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
index ac217aed6b2d..3637dcd081b8 100644
--- a/pkgs/development/haskell-modules/configuration-nix.nix
+++ b/pkgs/development/haskell-modules/configuration-nix.nix
@@ -1344,12 +1344,12 @@ self: super: builtins.intersectAttrs super {
 
   # Test have become more fussy in >= 2.0. We need to have which available for
   # tests to succeed and the makefile no longer finds happy by itself.
-  happy_2_1_2 = overrideCabal (drv: {
+  happy_2_1_3 = overrideCabal (drv: {
     buildTools = drv.buildTools or [ ] ++ [ pkgs.buildPackages.which ];
     preCheck = drv.preCheck or "" + ''
       export PATH="$PWD/dist/build/happy:$PATH"
     '';
-  }) super.happy_2_1_2;
+  }) super.happy_2_1_3;
   # Additionally install documentation
   jacinda = overrideCabal (drv: {
     enableSeparateDocOutput = true;
