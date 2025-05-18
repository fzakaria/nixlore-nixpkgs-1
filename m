From: "Yuxuan Shui" <yshuiv7@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zfs: map kernel make flags to what zfs expects
Date: Sun, 18 May 2025 15:45:36 +0000
Message-ID: <408433.patch.97919f674a21@nixpkgs.nixlore.dev>
In-Reply-To: <408433@nixpkgs.nixlore.dev>
References: <408433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408433/commits/97919f674a21a8916c4f5bab9b2a5a368d2e0747
X-GitHub-Login: yshui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #408428
---
 pkgs/os-specific/linux/zfs/generic.nix | 24 ++++++++++++++++++++++--
 1 file changed, 22 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/zfs/generic.nix b/pkgs/os-specific/linux/zfs/generic.nix
index 3360b2cc7319..89ae648efcd9 100644
--- a/pkgs/os-specific/linux/zfs/generic.nix
+++ b/pkgs/os-specific/linux/zfs/generic.nix
@@ -62,6 +62,26 @@ let
 
       smartmon = smartmontools.override { inherit enableMail; };
 
+      kernelMakeFlagsMap = {
+        CC = "KERNEL_CC";
+        LD = "KERNEL_LD";
+        LLVM = "KERNEL_LLVM";
+        CROSS_COMPILE = "KERNEL_CROSS_COMPILE";
+        ARCH = "KERNEL_ARCH";
+        HOSTCC = "CC";
+      };
+
+      mappedKernelMakeFlags = builtins.map (
+        x:
+        let
+          parts = builtins.match "([^=]*)=(.*)" x;
+          name = builtins.elemAt parts 0;
+          value = builtins.elemAt parts 1;
+          mappedName = kernelMakeFlagsMap."${name}" or name;
+        in
+        "${mappedName}=${value}"
+      ) kernelModuleMakeFlags;
+
       buildKernel = any (n: n == configFile) [
         "kernel"
         "all"
@@ -191,10 +211,10 @@ let
             "--with-linux=${kernel.dev}/lib/modules/${kernel.modDirVersion}/source"
             "--with-linux-obj=${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"
           ]
-          ++ kernelModuleMakeFlags
+          ++ mappedKernelMakeFlags
         );
 
-      makeFlags = optionals buildKernel kernelModuleMakeFlags;
+      makeFlags = optionals buildKernel mappedKernelMakeFlags;
 
       enableParallelBuilding = true;
 
