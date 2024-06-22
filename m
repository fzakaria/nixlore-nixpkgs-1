From: "Atemu" <atemu.main@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos/amdgpu: rename initrd option
Date: Sat, 22 Jun 2024 04:08:02 +0000
Message-ID: <321663.patch.12b50956d1b8@nixpkgs.nixlore.dev>
In-Reply-To: <321663@nixpkgs.nixlore.dev>
References: <321663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321663/commits/12b50956d1b848cbbef8fa268908bed072c54a81
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/hardware/amdgpu.nix | 25 ++++++++++++++++------
 1 file changed, 19 insertions(+), 6 deletions(-)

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
