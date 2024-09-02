From: "sanana" <umutinanerdogan@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] OVMF: build for loongarch64
Date: Mon, 02 Sep 2024 09:02:22 +0000
Message-ID: <338966.patch.4074fbdc6c28@nixpkgs.nixlore.dev>
In-Reply-To: <338966@nixpkgs.nixlore.dev>
References: <338966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338966/commits/4074fbdc6c28e443295f7f6451ec4223b7fe8703
X-GitHub-Login: lzcunt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now that the edk2 package has support for loongarch64, this patch
enables building OVMF for loongarch64.
---
 pkgs/applications/virtualization/OVMF/default.nix | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/virtualization/OVMF/default.nix b/pkgs/applications/virtualization/OVMF/default.nix
index aba83449423b..2c1e49ac2c3d 100644
--- a/pkgs/applications/virtualization/OVMF/default.nix
+++ b/pkgs/applications/virtualization/OVMF/default.nix
@@ -29,6 +29,7 @@
     x86_64 = "OvmfPkg/OvmfPkgX64.dsc";
     aarch64 = "ArmVirtPkg/ArmVirtQemu.dsc";
     riscv64 = "OvmfPkg/RiscVVirt/RiscVVirtQemu.dsc";
+    loongarch64 = "OvmfPkg/LoongArchVirt/LoongArchVirtQemu.dsc";
   }.${stdenv.hostPlatform.parsed.cpu.name}
   or (throw "Unsupported OVMF `projectDscPath` on ${stdenv.hostPlatform.parsed.cpu.name}")
 , fwPrefix ? {
@@ -36,6 +37,7 @@
     x86_64 = "OVMF";
     aarch64 = "AAVMF";
     riscv64 = "RISCV_VIRT";
+    loongarch64 = "LOONGARCH_VIRT";
   }.${stdenv.hostPlatform.parsed.cpu.name}
   or (throw "Unsupported OVMF `fwPrefix` on ${stdenv.hostPlatform.parsed.cpu.name}")
 , metaPlatforms ? edk2.meta.platforms
@@ -130,17 +132,17 @@ edk2.mkDerivation projectDscPath (finalAttrs: {
     export PYTHONPATH=$NIX_BUILD_TOP/debian/python:$PYTHONPATH
   '';
 
-  postBuild = lib.optionalString stdenv.hostPlatform.isAarch ''
+  postBuild = lib.optionalString (stdenv.hostPlatform.isAarch || stdenv.hostPlatform.isLoongArch64) ''
     (
     cd ${buildPrefix}/FV
     cp QEMU_EFI.fd ${fwPrefix}_CODE.fd
     cp QEMU_VARS.fd ${fwPrefix}_VARS.fd
-
+    )
+  '' + lib.optionalString stdenv.hostPlatform.isAarch ''
     # QEMU expects 64MiB CODE and VARS files on ARM/AARCH64 architectures
     # Truncate the firmware files to the expected size
-    truncate -s 64M ${fwPrefix}_CODE.fd
-    truncate -s 64M ${fwPrefix}_VARS.fd
-    )
+    truncate -s 64M ${buildPrefix}/FV/${fwPrefix}_CODE.fd
+    truncate -s 64M ${buildPrefix}/FV/${fwPrefix}_VARS.fd
   '' + lib.optionalString stdenv.hostPlatform.isRiscV ''
     truncate -s 32M ${buildPrefix}/FV/${fwPrefix}_CODE.fd
     truncate -s 32M ${buildPrefix}/FV/${fwPrefix}_VARS.fd
@@ -165,7 +167,7 @@ edk2.mkDerivation projectDscPath (finalAttrs: {
   postInstall = ''
     mkdir -vp $fd/FV
   '' + lib.optionalString (builtins.elem fwPrefix [
-    "OVMF" "AAVMF" "RISCV_VIRT"
+    "OVMF" "AAVMF" "RISCV_VIRT" "LOONGARCH_VIRT"
   ]) ''
     mv -v $out/FV/${fwPrefix}_{CODE,VARS}.fd $fd/FV
   '' + lib.optionalString stdenv.hostPlatform.isx86 ''
