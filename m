From: "kkoniuszy" <kkoniuszy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-cachyos: init at 6.6.43/6.10.2
Date: Tue, 30 Jul 2024 06:00:16 +0000
Message-ID: <330917.c2257528117@nixpkgs.nixlore.dev>
In-Reply-To: <330917@nixpkgs.nixlore.dev>
References: <330917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330917#issuecomment-2257528117
X-GitHub-Login: kkoniuszy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding that bool would make it easy to disable the out-of-tree version of v4l2loopback for this kernel.
```patch
From 7709e60d4cfb4f278e51a1e5c1a9c6755a0d7cbe Mon Sep 17 00:00:00 2001
From: Kacper Koniuszy <120419423+kkoniuszy@users.noreply.github.com>
Date: Tue, 30 Jul 2024 07:56:34 +0200
Subject: [PATCH] linux-cachyos: add isCachy flag and exclude v4l2loopback
 package

linux-cachyos already has v4l2loopback, so we shouldn't be building the
out-of-tree module for it.
---
 pkgs/os-specific/linux/kernel/cachyos-kernels.nix | 1 +
 pkgs/os-specific/linux/kernel/generic.nix         | 1 +
 pkgs/os-specific/linux/kernel/manual-config.nix   | 3 ++-
 pkgs/top-level/linux-kernels.nix                  | 4 ++--
 4 files changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/cachyos-kernels.nix b/pkgs/os-specific/linux/kernel/cachyos-kernels.nix
index 3871c2c30d8c..f74cf26a4d18 100644
--- a/pkgs/os-specific/linux/kernel/cachyos-kernels.nix
+++ b/pkgs/os-specific/linux/kernel/cachyos-kernels.nix
@@ -196,6 +196,7 @@ let
         inherit version;
         pname = "linux-cachyos";
         modDirVersion = version;
+        isCachy = true;
 
         src = pkgs.fetchurl {
           url = source.url;
diff --git a/pkgs/os-specific/linux/kernel/generic.nix b/pkgs/os-specific/linux/kernel/generic.nix
index 74e603623412..033505bb05f9 100644
--- a/pkgs/os-specific/linux/kernel/generic.nix
+++ b/pkgs/os-specific/linux/kernel/generic.nix
@@ -66,6 +66,7 @@ lib.makeOverridable ({ # The kernel source tarball.
 , isZen      ? false
 , isLibre    ? false
 , isHardened ? false
+, isCachy    ? false
 
 # easy overrides to stdenv.hostPlatform.linux-kernel members
 , autoModules ? stdenv.hostPlatform.linux-kernel.autoModules
diff --git a/pkgs/os-specific/linux/kernel/manual-config.nix b/pkgs/os-specific/linux/kernel/manual-config.nix
index 9c30f1fd70d0..1666665a8a0d 100644
--- a/pkgs/os-specific/linux/kernel/manual-config.nix
+++ b/pkgs/os-specific/linux/kernel/manual-config.nix
@@ -48,6 +48,7 @@ in lib.makeOverridable ({
   isZen      ? false,
   isLibre    ? false,
   isHardened ? false,
+  isCachy    ? false,
 
   # Whether to utilize the controversial import-from-derivation feature to parse the config
   allowImportFromDerivation ? false,
@@ -132,7 +133,7 @@ let
       passthru = rec {
         inherit version modDirVersion config kernelPatches configfile
           moduleBuildDependencies stdenv;
-        inherit isZen isHardened isLibre withRust;
+        inherit isZen isHardened isLibre isCachy withRust;
         isXen = lib.warn "The isXen attribute is deprecated. All Nixpkgs kernels that support it now have Xen enabled." true;
         baseVersion = lib.head (lib.splitString "-rc" version);
         kernelOlder = lib.versionOlder baseVersion;
diff --git a/pkgs/top-level/linux-kernels.nix b/pkgs/top-level/linux-kernels.nix
index 1c473177bbcb..aa00c6f6534e 100644
--- a/pkgs/top-level/linux-kernels.nix
+++ b/pkgs/top-level/linux-kernels.nix
@@ -326,7 +326,7 @@ in {
     inherit (kernel) stdenv; # in particular, use the same compiler by default
 
     # to help determine module compatibility
-    inherit (kernel) isZen isHardened isLibre;
+    inherit (kernel) isZen isHardened isLibre isCachy;
     inherit (kernel) kernelOlder kernelAtLeast;
     # Obsolete aliases (these packages do not depend on the kernel).
     inherit (pkgs) odp-dpdk pktgen; # added 2018-05
@@ -413,7 +413,7 @@ in {
 
     lkrg = callPackage ../os-specific/linux/lkrg {};
 
-    v4l2loopback = callPackage ../os-specific/linux/v4l2loopback { };
+    v4l2loopback = if !isCachy then callPackage ../os-specific/linux/v4l2loopback { } else null;
 
     lttng-modules = callPackage ../os-specific/linux/lttng-modules { };
 
-- 
2.45.2

```
