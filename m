From: "Will Leinweber" <will@bitfission.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] crystal: add llvmPackages passthru and use it for crystalline
Date: Wed, 10 Apr 2024 18:31:16 +0000
Message-ID: <303173.patch.47c7b064069e@nixpkgs.nixlore.dev>
In-Reply-To: <303173@nixpkgs.nixlore.dev>
References: <303173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303173/commits/47c7b064069e30a43c8ee3845fbf19c48177c965
X-GitHub-Login: will
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/crystal/default.nix | 1 +
 pkgs/top-level/all-packages.nix                | 2 +-
 2 files changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/crystal/default.nix b/pkgs/development/compilers/crystal/default.nix
index 7e01daed235d..61b468fdff82 100644
--- a/pkgs/development/compilers/crystal/default.nix
+++ b/pkgs/development/compilers/crystal/default.nix
@@ -247,6 +247,7 @@ let
       passthru.buildCrystalPackage = callPackage ./build-package.nix {
         crystal = finalAttrs.finalPackage;
       };
+      passthru.llvmPackages = llvmPackages;
 
       meta = with lib; {
         inherit (binary.meta) platforms;
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0819e8534a36..0cf3e7ecbe58 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14490,7 +14490,7 @@ with pkgs;
   crystal2nix = callPackage ../development/compilers/crystal2nix { };
 
   crystalline = callPackage ../development/tools/language-servers/crystalline {
-    llvmPackages = llvmPackages_18;
+    llvmPackages = crystal.llvmPackages;
   };
 
   icr = callPackage ../development/tools/icr { };
