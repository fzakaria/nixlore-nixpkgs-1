From: "sanana" <umutinanerdogan@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] nixos/make-disk-image: support partition layout `"legacy+boot"`
Date: Wed, 19 Mar 2025 20:10:13 +0000
Message-ID: <391368.patch.70bab5eee2a8@nixpkgs.nixlore.dev>
In-Reply-To: <391368@nixpkgs.nixlore.dev>
References: <391368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391368/commits/70bab5eee2a8ad6410efc381bb42f5246865e8ad
X-GitHub-Login: lzcunt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This patch adds a new partition layout type `"legacy+boot` which will
produce MBR images with a separate FAT32 boot partition. This is
necessary for adding a NixOS test for Limine on BIOS systems, as Limine
can't read ext4 partitions.
---
 nixos/lib/make-disk-image.nix | 31 ++++++++++++++++++++++++++++++-
 1 file changed, 30 insertions(+), 1 deletion(-)

diff --git a/nixos/lib/make-disk-image.nix b/nixos/lib/make-disk-image.nix
index 015d7e4dbe53..d418a4146294 100644
--- a/nixos/lib/make-disk-image.nix
+++ b/nixos/lib/make-disk-image.nix
@@ -39,6 +39,14 @@
 
   This partition layout is unsuitable for UEFI.
 
+  #### `legacy+boot`
+
+  The image is partitioned using MBR and:
+  - creates a FAT32 BOOT partition from 1MiB to specified `bootSize` parameter (256MiB by default), set it bootable ;
+  - creates a primary ext4 partition starting after the boot partition and extending to the full disk image
+
+  This partition layout is unsuitable for UEFI.
+
   #### `legacy+gpt`
 
   This partition table type uses GPT and:
@@ -106,7 +114,7 @@
   additionalSpace ? "512M",
 
   # size of the boot partition, is only used if partitionTableType is
-  # either "efi" or "hybrid"
+  # either "efi", "hybrid", or "legacy+boot"
   # This will be undersized slightly, as this is actually the offset of
   # the end of the partition. Generally it will be 1MiB smaller.
   bootSize ? "256M",
@@ -197,6 +205,7 @@
 assert (
   lib.assertOneOf "partitionTableType" partitionTableType [
     "legacy"
+    "legacy+boot"
     "legacy+gpt"
     "efi"
     "efixbootldr"
@@ -260,6 +269,7 @@ let
     {
       # switch-case
       legacy = "1";
+      "legacy+boot" = "2";
       "legacy+gpt" = "2";
       efi = "2";
       efixbootldr = "3";
@@ -276,6 +286,14 @@ let
           mkpart primary ext4 1MiB 100% \
           print
       '';
+      "legacy+boot" = ''
+        parted --script $diskImage -- \
+          mklabel msdos \
+          mkpart primary fat32 1MiB $bootSizeMiB \
+          set 1 boot on \
+          mkpart primary ext4 $bootSizeMiB 100% \
+          print
+      '';
       "legacy+gpt" = ''
         parted --script $diskImage -- \
           mklabel gpt \
@@ -540,6 +558,12 @@ let
                 # Add the 1MiB aligned reserved space (includes MBR)
                 reservedSpace=$(( mebibyte ))
               ''
+            else if partitionTableType == "legacy+boot" then
+              ''
+                # The explanation from the above "efi" case applies here too,
+                # but gptSpace is not needed without a GPT.
+                reservedSpace=$(( bootSize ))
+              ''
             else
               ''
                 reservedSpace=0
@@ -694,6 +718,11 @@ let
 
           ${lib.optionalString touchEFIVars "mount -t efivarfs efivarfs /sys/firmware/efi/efivars"}
         ''}
+        ${lib.optionalString (partitionTableType == "legacy+boot") ''
+          mkdir -p /mnt/boot
+          mkfs.vfat -n BOOT /dev/vda1
+          mount /dev/vda1 /mnt/boot
+        ''}
 
         # Install a configuration.nix
         mkdir -p /mnt/etc/nixos
