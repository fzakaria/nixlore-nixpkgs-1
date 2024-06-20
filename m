From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/hardware/amdgpu: enable opencl by default
Date: Thu, 20 Jun 2024 16:40:24 +0000
Message-ID: <321297.patch.213b4b255c8f@nixpkgs.nixlore.dev>
In-Reply-To: <321297@nixpkgs.nixlore.dev>
References: <321297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321297/commits/213b4b255c8f2c4d93a3a2683a4fa63eb817d1a8
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Opencl is used for example in ffmpeg for video filters.
Users might not be aware that they are missing drivers, so that seems
like a reasonable default.
---
 nixos/modules/services/hardware/amdgpu.nix | 30 +++++++++++++++++-----
 1 file changed, 24 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/services/hardware/amdgpu.nix b/nixos/modules/services/hardware/amdgpu.nix
index 24016fc64697..5cf858ba3c0b 100644
--- a/nixos/modules/services/hardware/amdgpu.nix
+++ b/nixos/modules/services/hardware/amdgpu.nix
@@ -10,11 +10,27 @@ in {
       series cards. Note: this removes support for analog video outputs,
       which is only available in the `radeon` driver
     '';
-    initrd.enable = lib.mkEnableOption ''
-      loading `amdgpu` kernelModule in stage 1.
-      Can fix lower resolution in boot screen during initramfs phase
-    '';
-    opencl.enable = lib.mkEnableOption ''OpenCL support using ROCM runtime library'';
+    enable = lib.mkEnableOption "AMD GPU";
+    initrd.enable = lib.mkOption {
+      description = ''
+        Enable loading `amdgpu` kernelModule in stage 1.
+        Can fix lower resolution in boot screen during initramfs phase
+      '';
+      type = lib.types.bool;
+      default = cfg.enable;
+      defaultText = "hardware.amdgpu.enable";
+    };
+    opencl.enable = lib.mkOption {
+      description = "Enable OpenCL support using Rusticl runtime library.";
+      type = lib.types.bool;
+      default = cfg.enable;
+      defaultText = "hardware.amdgpu.enable";
+    };
+    opencl.runtime = lib.mkOption {
+      description = "Enable OpenCL support using Rusticl runtime library.";
+      type = lib.types.enum [ "rusticl" "rocm" ];
+      default = "rusticl";
+    };
     # cfg.amdvlk option is defined in ./amdvlk.nix module
   };
 
@@ -30,7 +46,9 @@ in {
 
     hardware.opengl = lib.mkIf cfg.opencl.enable {
       enable = lib.mkDefault true;
-      extraPackages = [
+      extraPackages = if cfg.runtime == "rusticl" then [
+        pkgs.mesa.opencl
+      ] else [
         pkgs.rocmPackages.clr
         pkgs.rocmPackages.clr.icd
       ];
