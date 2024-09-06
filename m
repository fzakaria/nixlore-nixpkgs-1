From: "Felix Stupp" <felix.stupp@banananet.work>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/nixos-generate-config: detect need of virtio_iommu
Date: Fri, 06 Sep 2024 13:20:16 +0000
Message-ID: <340091.patch.dcc93e34d9df@nixpkgs.nixlore.dev>
In-Reply-To: <340091@nixpkgs.nixlore.dev>
References: <340091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340091/commits/dcc93e34d9df1c6753f125c1928518d01a1bd7bd
X-GitHub-Login: Zocker1999NET
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

decided to add this special case here because:
a) special case for scsi device also implemented
b) the IOMMU device must be available for the OS to be able to boot from
   a scsi or another PCIe device, when vIOMMU is enabled
   (at least under QEMU, see #340086)

also extended comments to:
- state references to where the IDs are defined & taken from
- added reason for special cases: necessity to reach boot device
---
 nixos/modules/installer/tools/nixos-generate-config.pl | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/installer/tools/nixos-generate-config.pl b/nixos/modules/installer/tools/nixos-generate-config.pl
index c441c717019e..6705e2b79699 100644
--- a/nixos/modules/installer/tools/nixos-generate-config.pl
+++ b/nixos/modules/installer/tools/nixos-generate-config.pl
@@ -187,10 +187,17 @@ sub pciCheck {
         push @imports, "(modulesPath + \"/hardware/network/broadcom-43xx.nix\")";
     }
 
-    # In case this is a virtio scsi device, we need to explicitly make this available.
+    # detect (QEMU) virtio devices possibly required for booting, IDs taken from:
+    # - https://github.com/qemu/qemu/blob/fa19879df1658f96ac07365fca8835b7decd6995/docs/specs/pci-ids.rst
+    # - https://github.com/qemu/qemu/blob/fa19879df1658f96ac07365fca8835b7decd6995/include/standard-headers/linux/virtio_ids.h
+    # virtio scsi devices (legacy ID & virtio Specification ID)
     if ($vendor eq "0x1af4" && ($device eq "0x1004" || $device eq "0x1048") ) {
         push @initrdAvailableKernelModules, "virtio_scsi";
     }
+    # virtio IOMMU device (needed for pci boot devices behind it)
+    if ($vendor eq "0x1af4" && $device eq "0x1057") {
+        push @initrdAvailableKernelModules, "virtio_iommu";
+    }
 
     # Can't rely on $module here, since the module may not be loaded
     # due to missing firmware.  Ideally we would check modules.pcimap
