From: "John Ericson" <John.Ericson@Obsidian.Systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] netbsd: No `_mainLibcExtraPaths`
Date: Fri, 21 Jun 2024 22:34:33 +0000
Message-ID: <321615.patch.7eace5c91531@nixpkgs.nixlore.dev>
In-Reply-To: <321615@nixpkgs.nixlore.dev>
References: <321615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321615/commits/7eace5c91531e835742d41eabb5a31bb093bd687
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These didn't actually affect `netbsd.compat`, so I inlined the variable
back to `libc` again.

(cherry picked from commit 80d3b5dbf95feb3a968b890886fd8f18b549dae8)
---
 pkgs/os-specific/bsd/netbsd/default.nix          | 13 -------------
 .../bsd/netbsd/pkgs/compat/package.nix           |  3 +--
 pkgs/os-specific/bsd/netbsd/pkgs/libc.nix        | 16 ++++++++++++++--
 3 files changed, 15 insertions(+), 17 deletions(-)

diff --git a/pkgs/os-specific/bsd/netbsd/default.nix b/pkgs/os-specific/bsd/netbsd/default.nix
index 16b231781e49..15e93de1f1ef 100644
--- a/pkgs/os-specific/bsd/netbsd/default.nix
+++ b/pkgs/os-specific/bsd/netbsd/default.nix
@@ -138,19 +138,6 @@ makeScopeWithSplicing' {
         inherit (buildPackages.buildPackages) rsync;
       };
 
-      _mainLibcExtraPaths = [
-        "common"
-        "lib/i18n_module"
-        "lib/libcrypt"
-        "lib/libm"
-        "lib/libpthread"
-        "lib/libresolv"
-        "lib/librpcsvc"
-        "lib/librt"
-        "lib/libutil"
-        "libexec/ld.elf_so"
-        "sys"
-      ];
 
       libc = self.callPackage ./pkgs/libc.nix {
         inherit (self) headers csu librt;
diff --git a/pkgs/os-specific/bsd/netbsd/pkgs/compat/package.nix b/pkgs/os-specific/bsd/netbsd/pkgs/compat/package.nix
index 1965c966cb9a..10431eb64048 100644
--- a/pkgs/os-specific/bsd/netbsd/pkgs/compat/package.nix
+++ b/pkgs/os-specific/bsd/netbsd/pkgs/compat/package.nix
@@ -11,7 +11,6 @@
   netbsdSetupHook,
   makeMinimal,
   rsync,
-  _mainLibcExtraPaths,
   version,
 }:
 
@@ -134,6 +133,6 @@ mkDerivation (
       "external/bsd/flex"
       "sys"
       "common/include/rpc/types.h"
-    ] ++ _mainLibcExtraPaths;
+    ];
   }
 )
diff --git a/pkgs/os-specific/bsd/netbsd/pkgs/libc.nix b/pkgs/os-specific/bsd/netbsd/pkgs/libc.nix
index d6b14445acd4..8f86691a4413 100644
--- a/pkgs/os-specific/bsd/netbsd/pkgs/libc.nix
+++ b/pkgs/os-specific/bsd/netbsd/pkgs/libc.nix
@@ -2,7 +2,6 @@
   lib,
   mkDerivation,
   defaultMakeFlags,
-  _mainLibcExtraPaths,
   bsdSetupHook,
   netbsdSetupHook,
   makeMinimal,
@@ -28,7 +27,20 @@ mkDerivation {
   path = "lib/libc";
   USE_FORT = "yes";
   MKPROFILE = "no";
-  extraPaths = _mainLibcExtraPaths ++ [ "external/bsd/jemalloc" ];
+  extraPaths = [
+    "common"
+    "lib/i18n_module"
+    "lib/libcrypt"
+    "lib/libm"
+    "lib/libpthread"
+    "lib/libresolv"
+    "lib/librpcsvc"
+    "lib/librt"
+    "lib/libutil"
+    "libexec/ld.elf_so"
+    "sys"
+    "external/bsd/jemalloc"
+  ];
   nativeBuildInputs = [
     bsdSetupHook
     netbsdSetupHook
