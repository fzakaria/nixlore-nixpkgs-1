From: "John Ericson" <John.Ericson@Obsidian.Systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] netbsd: Sort top package set file
Date: Sat, 22 Jun 2024 20:51:10 +0000
Message-ID: <321831.patch.10216fedcd9d@nixpkgs.nixlore.dev>
In-Reply-To: <321831@nixpkgs.nixlore.dev>
References: <321831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321831/commits/10216fedcd9d95a9214877e1e1fc56171f3c0f47
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 0bf10957e2679a6379f5e02e921a8f58ce18deac)
---
 pkgs/os-specific/bsd/netbsd/default.nix | 118 ++++++++++++------------
 1 file changed, 59 insertions(+), 59 deletions(-)

diff --git a/pkgs/os-specific/bsd/netbsd/default.nix b/pkgs/os-specific/bsd/netbsd/default.nix
index 1a00128dcb5b..f314ba5806f7 100644
--- a/pkgs/os-specific/bsd/netbsd/default.nix
+++ b/pkgs/os-specific/bsd/netbsd/default.nix
@@ -47,20 +47,6 @@ makeScopeWithSplicing' {
       # if we don't perform these manual calls, we get infinite recursion issues
       # because of the splices.
 
-      mkDerivation = self.callPackage ./pkgs/mkDerivation.nix {
-        inherit (buildPackages.netbsd)
-          netbsdSetupHook
-          makeMinimal
-          install
-          tsort
-          lorder
-          ;
-        inherit (buildPackages) mandoc;
-        inherit (buildPackages.buildPackages) rsync;
-      };
-
-      makeMinimal = self.callPackage ./pkgs/makeMinimal.nix { inherit (self) make; };
-
       compat = self.callPackage ./pkgs/compat/package.nix {
         inherit (buildPackages) coreutils;
         inherit (buildPackages.darwin) cctools-port;
@@ -68,33 +54,25 @@ makeScopeWithSplicing' {
         inherit (self) install;
       };
 
-      install = self.callPackage ./pkgs/install/package.nix {
-        inherit (self)
-          fts
-          mtree
-          make
-          compatIfNeeded
-          ;
-        inherit (buildPackages.netbsd) makeMinimal;
-      };
-
-      # See note in pkgs/stat/package.nix
-      stat = self.callPackage ./pkgs/stat/package.nix {
-        inherit (buildPackages.netbsd) makeMinimal install;
-      };
-
-      # See note in pkgs/stat/hook.nix
-      statHook = self.callPackage ./pkgs/stat/hook.nix { inherit (self) stat; };
-
-      tsort = self.callPackage ./pkgs/tsort.nix { inherit (buildPackages.netbsd) makeMinimal install; };
-
-      lorder = self.callPackage ./pkgs/lorder.nix { inherit (buildPackages.netbsd) makeMinimal install; };
-
       config = self.callPackage ./pkgs/config.nix {
         inherit (buildPackages.netbsd) makeMinimal install;
         inherit (self) cksum;
       };
 
+      csu = self.callPackage ./pkgs/csu.nix {
+        inherit (self) headers sys-headers ld_elf_so;
+        inherit (buildPackages.netbsd)
+          netbsdSetupHook
+          makeMinimal
+          install
+          genassym
+          gencat
+          lorder
+          tsort
+          statHook
+          ;
+      };
+
       include = self.callPackage ./pkgs/include.nix {
         inherit (buildPackages.netbsd)
           makeMinimal
@@ -105,74 +83,96 @@ makeScopeWithSplicing' {
         inherit (buildPackages) stdenv;
       };
 
-      sys-headers = self.callPackage ./pkgs/sys/headers.nix {
-        inherit (buildPackages.netbsd)
-          makeMinimal
-          install
-          tsort
-          lorder
-          statHook
-          uudecode
-          config
-          genassym
+      install = self.callPackage ./pkgs/install/package.nix {
+        inherit (self)
+          fts
+          mtree
+          make
+          compatIfNeeded
           ;
+        inherit (buildPackages.netbsd) makeMinimal;
       };
 
-      libutil = self.callPackage ./pkgs/libutil.nix {
+      libcMinimal = self.callPackage ./pkgs/libcMinimal.nix {
+        inherit (self) headers csu;
         inherit (buildPackages.netbsd)
           netbsdSetupHook
           makeMinimal
           install
+          genassym
+          gencat
           lorder
           tsort
           statHook
+          rpcgen
           ;
       };
 
       libpthread-headers = self.callPackage ./pkgs/libpthread/headers.nix { };
 
-      csu = self.callPackage ./pkgs/csu.nix {
-        inherit (self) headers sys-headers ld_elf_so;
+      librpcsvc = self.callPackage ./pkgs/librpcsvc.nix {
         inherit (buildPackages.netbsd)
           netbsdSetupHook
           makeMinimal
           install
-          genassym
-          gencat
           lorder
           tsort
           statHook
+          rpcgen
           ;
       };
 
-      libcMinimal = self.callPackage ./pkgs/libcMinimal.nix {
-        inherit (self) headers csu;
+      libutil = self.callPackage ./pkgs/libutil.nix {
         inherit (buildPackages.netbsd)
           netbsdSetupHook
           makeMinimal
           install
-          genassym
-          gencat
           lorder
           tsort
           statHook
-          rpcgen
           ;
       };
 
-      librpcsvc = self.callPackage ./pkgs/librpcsvc.nix {
+      lorder = self.callPackage ./pkgs/lorder.nix { inherit (buildPackages.netbsd) makeMinimal install; };
+
+      mtree = self.callPackage ./pkgs/mtree.nix { inherit (self) mknod; };
+
+      mkDerivation = self.callPackage ./pkgs/mkDerivation.nix {
         inherit (buildPackages.netbsd)
           netbsdSetupHook
           makeMinimal
           install
+          tsort
           lorder
+          ;
+        inherit (buildPackages) mandoc;
+        inherit (buildPackages.buildPackages) rsync;
+      };
+
+      makeMinimal = self.callPackage ./pkgs/makeMinimal.nix { inherit (self) make; };
+
+      # See note in pkgs/stat/package.nix
+      stat = self.callPackage ./pkgs/stat/package.nix {
+        inherit (buildPackages.netbsd) makeMinimal install;
+      };
+
+      # See note in pkgs/stat/hook.nix
+      statHook = self.callPackage ./pkgs/stat/hook.nix { inherit (self) stat; };
+
+      sys-headers = self.callPackage ./pkgs/sys/headers.nix {
+        inherit (buildPackages.netbsd)
+          makeMinimal
+          install
           tsort
+          lorder
           statHook
-          rpcgen
+          uudecode
+          config
+          genassym
           ;
       };
 
-      mtree = self.callPackage ./pkgs/mtree.nix { inherit (self) mknod; };
+      tsort = self.callPackage ./pkgs/tsort.nix { inherit (buildPackages.netbsd) makeMinimal install; };
     }
   );
 }
