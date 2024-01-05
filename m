From: "Kira Bruneau" <kira.bruneau@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/14] nixos/qemu-vm: add opengl hardware acceleration option
Date: Fri, 05 Jan 2024 20:54:43 +0000
Message-ID: <279009.patch.4e024eeeba14@nixpkgs.nixlore.dev>
In-Reply-To: <279009@nixpkgs.nixlore.dev>
References: <279009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279009/commits/4e024eeeba14935008a6e79b2bda27ecf5f49eaa
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This makes it possible to run most Wayland compositors inside a VM and
enables hardware acceleration for X11 desktop environments when
`hardware.opengl.enable = true` (without resorting to GPU passthrough
or software rendering).

Compositors like gamescope which rely on Vulkan still aren't supported
out of the box. Though, it looks like we could eventually support this
if we enable & use rutabaga when building qemu.

NOTE: I haven't tested this on aarch64-linux & darwin, but I assume it
should work based on the usage instructions I found at
https://github.com/knazarov/homebrew-qemu-virgl#usage---m1-macs.
---
 nixos/modules/virtualisation/qemu-vm.nix | 33 ++++++++++++++++++------
 1 file changed, 25 insertions(+), 8 deletions(-)

diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
index b5a8b08eee70..95a8d0ce7661 100644
--- a/nixos/modules/virtualisation/qemu-vm.nix
+++ b/nixos/modules/virtualisation/qemu-vm.nix
@@ -450,6 +450,16 @@ in
           '';
       };
 
+    virtualisation.opengl =
+      mkOption {
+        type = types.bool;
+        default = false;
+        description =
+          lib.mdDoc ''
+            Whether or not to run QEMU with OpenGL hardware acceleration.
+          '';
+      };
+
     virtualisation.cores =
       mkOption {
         type = types.ints.positive;
@@ -1153,12 +1163,15 @@ in
       (mkIf cfg.qemu.virtioKeyboard [
         "-device virtio-keyboard"
       ])
-      (mkIf pkgs.stdenv.hostPlatform.isx86 [
-        "-usb" "-device usb-tablet,bus=usb-bus.0"
-      ])
-      (mkIf pkgs.stdenv.hostPlatform.isAarch [
-        "-device virtio-gpu-pci" "-device usb-ehci,id=usb0" "-device usb-kbd" "-device usb-tablet"
-      ])
+      (mkIf pkgs.stdenv.hostPlatform.isx86 (mkMerge [
+        [ "-usb" "-device usb-tablet,bus=usb-bus.0" ]
+        (mkIf cfg.opengl [ "-vga none" "-device virtio-gpu-gl-pci" ])
+      ]))
+      (mkIf pkgs.stdenv.hostPlatform.isAarch (mkMerge [
+        [ "-device usb-ehci,id=usb0" "-device usb-kbd" "-device usb-tablet" ]
+        (mkIf cfg.opengl [ "-device virtio-gpu-gl-pci" ])
+        (mkIf (!cfg.opengl) [ "-device virtio-gpu-pci" ])
+      ]))
       (let
         alphaNumericChars = lowerChars ++ upperChars ++ (map toString (range 0 9));
         # Replace all non-alphanumeric characters with underscores
@@ -1175,9 +1188,13 @@ in
       (mkIf (cfg.bios != null) [
         "-bios ${cfg.bios}/bios.bin"
       ])
-      (mkIf (!cfg.graphics) [
-        "-nographic"
+      (mkIf cfg.graphics [
+        "-display default${lib.optionalString cfg.opengl ",gl=on"}"
       ])
+      (mkIf (!cfg.graphics) (mkMerge [
+        [ "-nographic" ]
+        (mkIf cfg.opengl [ "-display egl-headless" ])
+      ]))
       (mkIf (cfg.tpm.enable) [
         "-chardev socket,id=chrtpm,path=\"$NIX_SWTPM_DIR\"/socket"
         "-tpmdev emulator,id=tpm_dev_0,chardev=chrtpm"
