From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/12] haskellPackages.jacinda: adjust to happy 2.1.3 -> 2.1.4
Date: Mon, 27 Jan 2025 13:32:57 +0000
Message-ID: <377308.patch.788679cc4962@nixpkgs.nixlore.dev>
In-Reply-To: <377308@nixpkgs.nixlore.dev>
References: <377308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377308/commits/788679cc4962ac13961e2892818dcaa28a7e7b88
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 2 +-
 pkgs/development/haskell-modules/configuration-nix.nix    | 6 +++---
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index ff6b847ade21..cb15b8947502 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -165,7 +165,7 @@ self: super: {
 
   # jacinda needs latest version of alex and happy
   jacinda = super.jacinda.override {
-    happy = self.happy_2_1_3;
+    happy = self.happy_2_1_4;
   };
 
   # Test suite hangs on 32bit. Unclear if this is a bug or not, but if so, then
diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
index b65ef39151ac..90bc4d478015 100644
--- a/pkgs/development/haskell-modules/configuration-nix.nix
+++ b/pkgs/development/haskell-modules/configuration-nix.nix
@@ -1304,11 +1304,11 @@ self: super: builtins.intersectAttrs super {
       '';
     })) {
       inherit (super) happy;
-      happy_2_1_3 = super.happy_2_1_3.override {
-        happy-lib = self.happy-lib_2_1_3;
+      happy_2_1_4 = super.happy_2_1_4.override {
+        happy-lib = self.happy-lib_2_1_4;
       };
     })
-    happy_2_1_3
+    happy_2_1_4
     happy
     ;
 
