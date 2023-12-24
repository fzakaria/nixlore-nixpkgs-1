From: "Someone Serge" <sergei.kozlukov@aalto.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] nixos/nvidia: update the obsolete references to hardware.opengl
Date: Sun, 24 Dec 2023 22:18:08 +0000
Message-ID: <276558.patch.49c8d09829c0@nixpkgs.nixlore.dev>
In-Reply-To: <276558@nixpkgs.nixlore.dev>
References: <276558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276558/commits/49c8d09829c02ae204e09185d4636066b28c9f61
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/hardware/video/nvidia.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/hardware/video/nvidia.nix b/nixos/modules/hardware/video/nvidia.nix
index 3b983f768f91..24c045615667 100644
--- a/nixos/modules/hardware/video/nvidia.nix
+++ b/nixos/modules/hardware/video/nvidia.nix
@@ -286,11 +286,11 @@ in {
           KERNEL=="nvidia_uvm", RUN+="${pkgs.runtimeShell} -c 'mknod -m 666 /dev/nvidia-uvm c $$(grep nvidia-uvm /proc/devices | cut -d \  -f 1) 0'"
           KERNEL=="nvidia_uvm", RUN+="${pkgs.runtimeShell} -c 'mknod -m 666 /dev/nvidia-uvm-tools c $$(grep nvidia-uvm /proc/devices | cut -d \  -f 1) 1'"
         '';
-        hardware.opengl = {
-          extraPackages = [
+        hardware.impure-drivers = {
+          packages = [
             nvidia_x11.out
           ];
-          extraPackages32 = [
+          packages32 = [
             nvidia_x11.lib32
           ];
         };
@@ -453,11 +453,11 @@ in {
           "egl/egl_external_platform.d".source = "/run/opengl-driver/share/egl/egl_external_platform.d/";
         };
 
-        hardware.opengl = {
-          extraPackages = [
+        hardware.impure-drivers = {
+          packages = [
             pkgs.nvidia-vaapi-driver
           ];
-          extraPackages32 = [
+          packages32 = [
             pkgs.pkgsi686Linux.nvidia-vaapi-driver
           ];
         };
