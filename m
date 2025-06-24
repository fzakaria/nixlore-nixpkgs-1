From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos/amdgpu: rename initrd option
Date: Tue, 24 Jun 2025 16:54:43 +0000
Message-ID: <419624.patch.3e6c845df024@nixpkgs.nixlore.dev>
In-Reply-To: <419624@nixpkgs.nixlore.dev>
References: <419624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419624/commits/3e6c845df02456ebdd6edc9097f32a8ebd0329f0
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Atemu <git@atemu.net>
---
 .../manual/release-notes/rl-2411.section.md   |  2 +-
 nixos/modules/services/hardware/amdgpu.nix    | 25 ++++++++++++++-----
 nixos/modules/system/boot/unl0kr.nix          |  2 +-
 3 files changed, 21 insertions(+), 8 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2411.section.md b/nixos/doc/manual/release-notes/rl-2411.section.md
index fc335a19f4ef..af3885d5d2f7 100644
--- a/nixos/doc/manual/release-notes/rl-2411.section.md
+++ b/nixos/doc/manual/release-notes/rl-2411.section.md
@@ -27,7 +27,7 @@
   These versions only work with old compiler versions that will be unsupported by the time of the Nixpkgs 25.05 release.
   In the future, users should expect CUDA versions to be dropped as the compiler versions they require leave upstream support windows.
 
-- Convenience options for `amdgpu`, the open source driver for Radeon cards, are now available under [`hardware.amdgpu`](#opt-hardware.amdgpu.initrd.enable).
+- Convenience options for `amdgpu`, the open source driver for Radeon cards, are now available under [`hardware.amdgpu`](#opt-hardware.amdgpu.kernelModule.inInitrd).
 
 - [AMDVLK](https://github.com/GPUOpen-Drivers/AMDVLK), AMD's open source Vulkan driver, is now available to be configured under the [`hardware.amdgpu.amdvlk`](#opt-hardware.amdgpu.amdvlk.enable) option.
   This also allows configuring runtime settings for AMDVLK, including enabling experimental features.
diff --git a/nixos/modules/services/hardware/amdgpu.nix b/nixos/modules/services/hardware/amdgpu.nix
index 4aff9cdd077d..1da97d3b7754 100644
--- a/nixos/modules/services/hardware/amdgpu.nix
+++ b/nixos/modules/services/hardware/amdgpu.nix
@@ -17,11 +17,6 @@ in
       which is only available in the `radeon` driver
     '';
 
-    initrd.enable = lib.mkEnableOption ''
-      loading `amdgpu` kernelModule in stage 1.
-      Can fix lower resolution in boot screen during initramfs phase
-    '';
-
     overdrive = {
       enable = lib.mkEnableOption ''`amdgpu` overdrive mode for overclocking'';
 
@@ -39,10 +34,28 @@ in
       };
     };
 
+    kernelModule = {
+      inInitrd = lib.mkEnableOption ''
+        installing the `amdgpu` kernelModule into the initrd; making it
+        available in stage 1 of the boot process.
+
+        This allows for an earlier modeset to apply the preferred resolution in
+        the beginning of the initramfs phase rather than after it.
+      '';
+    };
+
     opencl.enable = lib.mkEnableOption ''OpenCL support using ROCM runtime library'';
     # cfg.amdvlk option is defined in ./amdvlk.nix module
   };
 
+  imports = [
+    # This can be removed post 24.11; it was only ever in unstable
+    (lib.mkRenamedOptionModule
+      [ "hardware" "amdgpu" "initrd" "enable" ]
+      [ "hardware" "amdgpu" "kernelModule" "inInitrd" ]
+    )
+  ];
+
   config = {
     boot.kernelParams =
       lib.optionals cfg.legacySupport.enable [
@@ -55,7 +68,7 @@ in
         "amdgpu.ppfeaturemask=${cfg.overdrive.ppfeaturemask}"
       ];
 
-    boot.initrd.kernelModules = lib.optionals cfg.initrd.enable [ "amdgpu" ];
+    boot.initrd.kernelModules = lib.optionals cfg.kernelModule.inInitrd [ "amdgpu" ];
 
     hardware.graphics = lib.mkIf cfg.opencl.enable {
       enable = lib.mkDefault true;
diff --git a/nixos/modules/system/boot/unl0kr.nix b/nixos/modules/system/boot/unl0kr.nix
index 7b7197cb0c10..89a34215061b 100644
--- a/nixos/modules/system/boot/unl0kr.nix
+++ b/nixos/modules/system/boot/unl0kr.nix
@@ -55,7 +55,7 @@ in
     ];
 
     warnings = lib.mkMerge [
-      (lib.mkIf (config.hardware.amdgpu.initrd.enable) [
+      (lib.mkIf (config.hardware.amdgpu.kernelModule.inInitrd) [
         ''Use early video loading at your risk. It's not guaranteed to work with unl0kr.''
       ])
       (lib.mkIf (config.boot.plymouth.enable) [
