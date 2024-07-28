From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] pkgs/top-level/release.nix: enable pkgsLLVM
Date: Sun, 28 Jul 2024 03:36:11 +0000
Message-ID: <330567.patch.d3a26a4a6a9a@nixpkgs.nixlore.dev>
In-Reply-To: <330567@nixpkgs.nixlore.dev>
References: <330567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330567/commits/d3a26a4a6a9ae8b74a2d806d1c8f6b924a8ca7ee
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/release.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/release.nix b/pkgs/top-level/release.nix
index 0140f0bd9d6a..86e42546fe88 100644
--- a/pkgs/top-level/release.nix
+++ b/pkgs/top-level/release.nix
@@ -69,6 +69,7 @@ let
     id
     isDerivation
     optionals
+    subtractLists
     ;
 
   inherit (release-lib.lib.attrsets) unionOfDisjoint;
@@ -320,6 +321,8 @@ let
   jobs = let
     packagePlatforms = release-lib.recursiveMapPackages
       (if attrNamesOnly then id else release-lib.getPlatforms);
+    packagePlatformsExclude = systems: release-lib.recursiveMapPackages
+      (if attrNamesOnly then id else (drv: subtractLists (release-lib.getPlatforms drv) systems));
     packageJobs = packagePlatforms pkgs // {
       haskell.compiler = packagePlatforms pkgs.haskell.compiler;
       haskellPackages = packagePlatforms pkgs.haskellPackages;
@@ -340,7 +343,7 @@ let
       idrisPackages = packagePlatforms pkgs.idrisPackages;
       agdaPackages = packagePlatforms pkgs.agdaPackages;
 
-      pkgsLLVM.stdenv = [ "x86_64-linux" "aarch64-linux" ];
+      pkgsLLVM = packagePlatformsExclude [ "aarch64-darwin" "x86_64-darwin" ] pkgs.pkgsLLVM;
       pkgsArocc.stdenv = [ "x86_64-linux" "aarch64-linux" ];
       pkgsZig.stdenv = [ "x86_64-linux" "aarch64-linux" ];
       pkgsMusl.stdenv = [ "x86_64-linux" "aarch64-linux" ];
