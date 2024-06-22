From: "John Ericson" <John.Ericson@Obsidian.Systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] netbsd: let-bind `buildNetbsd`
Date: Sat, 22 Jun 2024 20:51:11 +0000
Message-ID: <321831.patch.08a6ed8c6cd7@nixpkgs.nixlore.dev>
In-Reply-To: <321831@nixpkgs.nixlore.dev>
References: <321831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321831/commits/08a6ed8c6cd7af408761e12b230fbcccebca15c0
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This way there is less "knowing our own name".

(cherry picked from commit 0281c72ed31f2457ff01ba463cdf57cf56bc8120)
---
 pkgs/os-specific/bsd/netbsd/default.nix | 35 ++++++++++++++-----------
 1 file changed, 19 insertions(+), 16 deletions(-)

diff --git a/pkgs/os-specific/bsd/netbsd/default.nix b/pkgs/os-specific/bsd/netbsd/default.nix
index f314ba5806f7..eeccd0fa07ea 100644
--- a/pkgs/os-specific/bsd/netbsd/default.nix
+++ b/pkgs/os-specific/bsd/netbsd/default.nix
@@ -8,8 +8,13 @@
   fetchcvs,
 }:
 
-makeScopeWithSplicing' {
+let
   otherSplices = generateSplicesForMkScope "netbsd";
+  buildNetbsd = otherSplices.selfBuildHost;
+in
+
+makeScopeWithSplicing' {
+  inherit otherSplices;
   f = (
     self:
     lib.packagesFromDirectoryRecursive {
@@ -50,18 +55,18 @@ makeScopeWithSplicing' {
       compat = self.callPackage ./pkgs/compat/package.nix {
         inherit (buildPackages) coreutils;
         inherit (buildPackages.darwin) cctools-port;
-        inherit (buildPackages.netbsd) makeMinimal;
+        inherit (buildNetbsd) makeMinimal;
         inherit (self) install;
       };
 
       config = self.callPackage ./pkgs/config.nix {
-        inherit (buildPackages.netbsd) makeMinimal install;
+        inherit (buildNetbsd) makeMinimal install;
         inherit (self) cksum;
       };
 
       csu = self.callPackage ./pkgs/csu.nix {
         inherit (self) headers sys-headers ld_elf_so;
-        inherit (buildPackages.netbsd)
+        inherit (buildNetbsd)
           netbsdSetupHook
           makeMinimal
           install
@@ -74,7 +79,7 @@ makeScopeWithSplicing' {
       };
 
       include = self.callPackage ./pkgs/include.nix {
-        inherit (buildPackages.netbsd)
+        inherit (buildNetbsd)
           makeMinimal
           install
           nbperf
@@ -90,12 +95,12 @@ makeScopeWithSplicing' {
           make
           compatIfNeeded
           ;
-        inherit (buildPackages.netbsd) makeMinimal;
+        inherit (buildNetbsd) makeMinimal;
       };
 
       libcMinimal = self.callPackage ./pkgs/libcMinimal.nix {
         inherit (self) headers csu;
-        inherit (buildPackages.netbsd)
+        inherit (buildNetbsd)
           netbsdSetupHook
           makeMinimal
           install
@@ -111,7 +116,7 @@ makeScopeWithSplicing' {
       libpthread-headers = self.callPackage ./pkgs/libpthread/headers.nix { };
 
       librpcsvc = self.callPackage ./pkgs/librpcsvc.nix {
-        inherit (buildPackages.netbsd)
+        inherit (buildNetbsd)
           netbsdSetupHook
           makeMinimal
           install
@@ -123,7 +128,7 @@ makeScopeWithSplicing' {
       };
 
       libutil = self.callPackage ./pkgs/libutil.nix {
-        inherit (buildPackages.netbsd)
+        inherit (buildNetbsd)
           netbsdSetupHook
           makeMinimal
           install
@@ -133,12 +138,12 @@ makeScopeWithSplicing' {
           ;
       };
 
-      lorder = self.callPackage ./pkgs/lorder.nix { inherit (buildPackages.netbsd) makeMinimal install; };
+      lorder = self.callPackage ./pkgs/lorder.nix { inherit (buildNetbsd) makeMinimal install; };
 
       mtree = self.callPackage ./pkgs/mtree.nix { inherit (self) mknod; };
 
       mkDerivation = self.callPackage ./pkgs/mkDerivation.nix {
-        inherit (buildPackages.netbsd)
+        inherit (buildNetbsd)
           netbsdSetupHook
           makeMinimal
           install
@@ -152,15 +157,13 @@ makeScopeWithSplicing' {
       makeMinimal = self.callPackage ./pkgs/makeMinimal.nix { inherit (self) make; };
 
       # See note in pkgs/stat/package.nix
-      stat = self.callPackage ./pkgs/stat/package.nix {
-        inherit (buildPackages.netbsd) makeMinimal install;
-      };
+      stat = self.callPackage ./pkgs/stat/package.nix { inherit (buildNetbsd) makeMinimal install; };
 
       # See note in pkgs/stat/hook.nix
       statHook = self.callPackage ./pkgs/stat/hook.nix { inherit (self) stat; };
 
       sys-headers = self.callPackage ./pkgs/sys/headers.nix {
-        inherit (buildPackages.netbsd)
+        inherit (buildNetbsd)
           makeMinimal
           install
           tsort
@@ -172,7 +175,7 @@ makeScopeWithSplicing' {
           ;
       };
 
-      tsort = self.callPackage ./pkgs/tsort.nix { inherit (buildPackages.netbsd) makeMinimal install; };
+      tsort = self.callPackage ./pkgs/tsort.nix { inherit (buildNetbsd) makeMinimal install; };
     }
   );
 }
