From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/14] lib/systems: remove `linux-kernel.name`
Date: Wed, 25 Jun 2025 14:28:49 +0000
Message-ID: <419895.patch.0be2ffc2bcc6@nixpkgs.nixlore.dev>
In-Reply-To: <419895@nixpkgs.nixlore.dev>
References: <419895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419895/commits/0be2ffc2bcc6f6b955a256789da16e50e36331df
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was basically unused.
---
 lib/systems/platforms.nix                 | 16 ----------------
 nixos/release.nix                         |  2 +-
 pkgs/os-specific/linux/kernel/generic.nix |  7 +------
 3 files changed, 2 insertions(+), 23 deletions(-)

diff --git a/lib/systems/platforms.nix b/lib/systems/platforms.nix
index 9550eed94fe8..1908d83522be 100644
--- a/lib/systems/platforms.nix
+++ b/lib/systems/platforms.nix
@@ -9,8 +9,6 @@
 rec {
   pc = {
     linux-kernel = {
-      name = "pc";
-
       baseConfig = "defconfig";
       # Build whatever possible as a module, if not stated in the extra config.
       autoModules = true;
@@ -20,8 +18,6 @@ rec {
 
   powernv = {
     linux-kernel = {
-      name = "PowerNV";
-
       baseConfig = "powernv_defconfig";
       target = "vmlinux";
       autoModules = true;
@@ -42,8 +38,6 @@ rec {
 
   armv5tel-multiplatform = {
     linux-kernel = {
-      name = "armv5tel-multiplatform";
-
       baseConfig = "multi_v5_defconfig";
       DTB = true;
       autoModules = true;
@@ -57,8 +51,6 @@ rec {
 
   raspberrypi = {
     linux-kernel = {
-      name = "raspberrypi";
-
       baseConfig = "bcm2835_defconfig";
       DTB = true;
       autoModules = true;
@@ -99,7 +91,6 @@ rec {
 
   # https://developer.android.com/ndk/guides/abis#v7a
   armv7a-android = {
-    linux-kernel.name = "armeabi-v7a";
     gcc = {
       arch = "armv7-a";
       float-abi = "softfp";
@@ -109,7 +100,6 @@ rec {
 
   armv7l-hf-multiplatform = {
     linux-kernel = {
-      name = "armv7l-hf-multiplatform";
       baseConfig = "defconfig";
       DTB = true;
       autoModules = true;
@@ -141,7 +131,6 @@ rec {
 
   aarch64-multiplatform = {
     linux-kernel = {
-      name = "aarch64-multiplatform";
       baseConfig = "defconfig";
       DTB = true;
       autoModules = true;
@@ -170,9 +159,6 @@ rec {
   ##
 
   ben_nanonote = {
-    linux-kernel = {
-      name = "ben_nanonote";
-    };
     gcc = {
       arch = "mips32";
       float = "soft";
@@ -231,7 +217,6 @@ rec {
 
   riscv-multiplatform = {
     linux-kernel = {
-      name = "riscv-multiplatform";
       target = "Image";
       autoModules = true;
       preferBuiltin = true;
@@ -252,7 +237,6 @@ rec {
       cmodel = "medium";
     };
     linux-kernel = {
-      name = "loongarch-multiplatform";
       target = "vmlinuz.efi";
       autoModules = true;
       preferBuiltin = true;
diff --git a/nixos/release.nix b/nixos/release.nix
index 3bcacf1e471c..5b26b69eca5b 100644
--- a/nixos/release.nix
+++ b/nixos/release.nix
@@ -120,7 +120,7 @@ let
     tarball
     // {
       meta = {
-        description = "NixOS system tarball for ${system} - ${stdenv.hostPlatform.linux-kernel.name}";
+        description = "NixOS system tarball for ${system}";
         maintainers = map (x: lib.maintainers.${x}) maintainers;
       };
       inherit config;
diff --git a/pkgs/os-specific/linux/kernel/generic.nix b/pkgs/os-specific/linux/kernel/generic.nix
index 50c5d9683760..41cea206d599 100644
--- a/pkgs/os-specific/linux/kernel/generic.nix
+++ b/pkgs/os-specific/linux/kernel/generic.nix
@@ -64,11 +64,7 @@ let
       # symbolic name and `patch' is the actual patch.  The patch may
       # optionally be compressed with gzip or bzip2.
       kernelPatches ? [ ],
-      ignoreConfigErrors ?
-        !lib.elem stdenv.hostPlatform.linux-kernel.name [
-          "aarch64-multiplatform"
-          "pc"
-        ],
+      ignoreConfigErrors ? !(stdenv.hostPlatform.isx86 || stdenv.hostPlatform.isAarch64),
       extraMeta ? { },
       extraPassthru ? { },
 
@@ -199,7 +195,6 @@ let
 
         RUST_LIB_SRC = lib.optionalString withRust rustPlatform.rustLibSrc;
 
-        platformName = stdenv.hostPlatform.linux-kernel.name;
         # e.g. "defconfig"
         kernelBaseConfig =
           if defconfig != null then defconfig else stdenv.hostPlatform.linux-kernel.baseConfig;
