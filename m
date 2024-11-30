From: "Audrey Dutcher" <audrey@rhelmot.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] freebsd: improve overridability again
Date: Sat, 30 Nov 2024 05:54:13 +0000
Message-ID: <360313.patch.6bf41de4b5be@nixpkgs.nixlore.dev>
In-Reply-To: <360313@nixpkgs.nixlore.dev>
References: <360313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360313/commits/6bf41de4b5bec2eb908fa482b37cbe30d150c182
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/bsd/freebsd/pkgs/compat/package.nix | 4 +++-
 pkgs/os-specific/bsd/freebsd/pkgs/init.nix           | 1 -
 pkgs/os-specific/bsd/freebsd/pkgs/libcMinimal.nix    | 3 ++-
 pkgs/os-specific/bsd/freebsd/pkgs/libmd.nix          | 4 +++-
 pkgs/os-specific/bsd/freebsd/pkgs/libprocstat.nix    | 3 ++-
 pkgs/os-specific/bsd/freebsd/pkgs/libthr.nix         | 3 ++-
 pkgs/os-specific/bsd/freebsd/pkgs/rtld-elf.nix       | 3 ++-
 7 files changed, 14 insertions(+), 7 deletions(-)

diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/compat/package.nix b/pkgs/os-specific/bsd/freebsd/pkgs/compat/package.nix
index 961b31d0720a..12824de8472a 100644
--- a/pkgs/os-specific/bsd/freebsd/pkgs/compat/package.nix
+++ b/pkgs/os-specific/bsd/freebsd/pkgs/compat/package.nix
@@ -11,6 +11,7 @@
   freebsd-lib,
   expat,
   zlib,
+  extraSrc ? [ ],
 }:
 
 let
@@ -115,7 +116,8 @@ mkDerivation {
 
       # idk bro
       "sys/sys/kbio.h"
-    ];
+    ]
+    ++ extraSrc;
 
   preBuild =
     ''
diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/init.nix b/pkgs/os-specific/bsd/freebsd/pkgs/init.nix
index d02642c712ab..b5a1f15b2b22 100644
--- a/pkgs/os-specific/bsd/freebsd/pkgs/init.nix
+++ b/pkgs/os-specific/bsd/freebsd/pkgs/init.nix
@@ -2,7 +2,6 @@
 mkDerivation {
   path = "sbin/init";
   extraPaths = [ "sbin/mount" ];
-  NO_FSCHG = "yes";
   MK_TESTS = "no";
 
   meta.broken = !stdenv.hostPlatform.isStatic;
diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/libcMinimal.nix b/pkgs/os-specific/bsd/freebsd/pkgs/libcMinimal.nix
index 9da5df30df53..39cd09024fae 100644
--- a/pkgs/os-specific/bsd/freebsd/pkgs/libcMinimal.nix
+++ b/pkgs/os-specific/bsd/freebsd/pkgs/libcMinimal.nix
@@ -6,6 +6,7 @@
   byacc,
   gencat,
   csu,
+  extraSrc ? [ ],
 }:
 
 mkDerivation {
@@ -31,7 +32,7 @@ mkDerivation {
     "etc/group"
     "etc/master.passwd"
     "etc/shells"
-  ];
+  ] ++ extraSrc;
 
   outputs = [
     "out"
diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/libmd.nix b/pkgs/os-specific/bsd/freebsd/pkgs/libmd.nix
index a2ff458274e2..0062dac44d87 100644
--- a/pkgs/os-specific/bsd/freebsd/pkgs/libmd.nix
+++ b/pkgs/os-specific/bsd/freebsd/pkgs/libmd.nix
@@ -13,15 +13,17 @@
   # this is set to true when used as the dependency of install
   # this is set to false when used as the dependency of libc
   bootstrapInstallation ? false,
+  extraSrc ? [ ],
 }:
 
 mkDerivation (
   {
+    pname = "libmd" + lib.optionalString bootstrapInstallation "-boot";
     path = "lib/libmd";
     extraPaths = [
       "sys/crypto"
       "sys/sys"
-    ];
+    ] ++ extraSrc;
 
     outputs = [
       "out"
diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/libprocstat.nix b/pkgs/os-specific/bsd/freebsd/pkgs/libprocstat.nix
index 15c7729919d4..69c23fca74a4 100644
--- a/pkgs/os-specific/bsd/freebsd/pkgs/libprocstat.nix
+++ b/pkgs/os-specific/bsd/freebsd/pkgs/libprocstat.nix
@@ -7,6 +7,7 @@
   libutil,
   libelf,
   csu,
+  extraSrc ? [ ],
 }:
 
 mkDerivation {
@@ -17,7 +18,7 @@ mkDerivation {
     "sys/contrib/pcg-c"
     "sys/opencrypto"
     "sys/crypto"
-  ];
+  ] ++ extraSrc;
 
   outputs = [
     "out"
diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/libthr.nix b/pkgs/os-specific/bsd/freebsd/pkgs/libthr.nix
index f8f4e3e5978e..15d2358da990 100644
--- a/pkgs/os-specific/bsd/freebsd/pkgs/libthr.nix
+++ b/pkgs/os-specific/bsd/freebsd/pkgs/libthr.nix
@@ -4,6 +4,7 @@
   include,
   libgcc,
   csu,
+  extraSrc ? [ ],
 }:
 
 mkDerivation {
@@ -12,7 +13,7 @@ mkDerivation {
     "lib/libthread_db"
     "lib/libc" # needs /include + arch-specific files
     "libexec/rtld-elf"
-  ];
+  ] ++ extraSrc;
 
   outputs = [
     "out"
diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/rtld-elf.nix b/pkgs/os-specific/bsd/freebsd/pkgs/rtld-elf.nix
index 1a9aba91c252..34bf582b86ed 100644
--- a/pkgs/os-specific/bsd/freebsd/pkgs/rtld-elf.nix
+++ b/pkgs/os-specific/bsd/freebsd/pkgs/rtld-elf.nix
@@ -5,6 +5,7 @@
   flex,
   byacc,
   csu,
+  extraSrc ? [ ],
 }:
 
 mkDerivation {
@@ -26,7 +27,7 @@ mkDerivation {
     "sys/kern"
     "sys/libkern"
     "sys/crypto"
-  ];
+  ] ++ extraSrc;
 
   outputs = [
     "out"
