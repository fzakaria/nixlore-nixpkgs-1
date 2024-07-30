From: "kkoniuszy" <kkoniuszy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-cachyos: init at 6.6.43/6.10.2
Date: Tue, 30 Jul 2024 06:24:26 +0000
Message-ID: <330917.c2257560952@nixpkgs.nixlore.dev>
In-Reply-To: <330917@nixpkgs.nixlore.dev>
References: <330917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330917#issuecomment-2257560952
X-GitHub-Login: kkoniuszy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We could also simplify the derivation by using the same kernel sources as the rest of nixpkgs:
```patch
From b3d80af26659c125db932500010526c2e58d22b1 Mon Sep 17 00:00:00 2001
From: Kacper Koniuszy <120419423+kkoniuszy@users.noreply.github.com>
Date: Tue, 30 Jul 2024 08:21:39 +0200
Subject: [PATCH] linux-cachyos: use the kernel sources from kernels-org.json

Instead of explicitly setting the kernel source, we can use the same one
as rest of nixpkgs. This will help keep this package more up to date, as
we will only need to take care of updating the Cachy patchset.
---
 .../linux/kernel/cachyos-kernels.nix          | 31 +++++++++----------
 1 file changed, 14 insertions(+), 17 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/cachyos-kernels.nix b/pkgs/os-specific/linux/kernel/cachyos-kernels.nix
index f74cf26a4d18..452196a8910b 100644
--- a/pkgs/os-specific/linux/kernel/cachyos-kernels.nix
+++ b/pkgs/os-specific/linux/kernel/cachyos-kernels.nix
@@ -15,13 +15,13 @@ let
     hash = "sha256-KTvZxYy+UgLNg1DYBMrJrRdxDo3N5ususlrHyRBS7C8=";
   };
 
-  ltsVariant = {
-    version = "6.6.43";
+  allKernels = builtins.fromJSON (builtins.readFile ./kernels-org.json);
+
+  ltsVariant = let
+    branch = "6.6";
+  in {
     variantDescription = "Linux EEVDF-BORE scheduler Kernel by CachyOS with other patches and improvements";
-    source = {
-      url = "mirror://kernel/linux/kernel/v6.x/linux-6.6.43.tar.xz";
-      hash = "sha256-Ctg7Ghp4ChqtlI1VqlXuY8UMYm8tRpELnSGAAo0QCl4=";
-    };
+    source = allKernels."${branch}";
     patches = [
       {
         name = "cachyos-base-all";
@@ -99,13 +99,11 @@ let
     };
   };
 
-  mainVariant = {
-    version = "6.10.2";
+  mainVariant = let
+    branch = "6.10";
+  in {
     variantDescription = "Linux SCHED-EXT + BORE + Cachy Sauce Kernel by CachyOS with other patches and improvements";
-    source = {
-      url = "mirror://kernel/linux/kernel/v6.x/linux-6.10.2.tar.xz";
-      hash = "sha256-c9hSDdnLpaz8XnII52s12XQLiq44IQqSJOMuxMDSm3A=";
-    };
+    source = allKernels."${branch}";
     patches = [
       {
         name = "cachyos-base-all";
@@ -184,23 +182,22 @@ let
 
   cachyosKernelFor =
     {
-      version,
-      variantDescription,
       source,
+      variantDescription,
       patches,
       config,
     }:
     buildLinux (
       args
       // rec {
-        inherit version;
+        inherit (source) version;
         pname = "linux-cachyos";
         modDirVersion = version;
         isCachy = true;
 
         src = pkgs.fetchurl {
-          url = source.url;
-          hash = source.hash;
+          url = "mirror://kernel/linux/kernel/v${lib.versions.major version}.x/linux-${version}.tar.xz";
+          inherit (source) hash;
         };
 
         kernelPatches = patches;
-- 
2.45.2

```
