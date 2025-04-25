From: "Andrew Voynov" <andrewvoynov.b@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] docs: fix byte prefixes for virtualisation and images
Date: Fri, 25 Apr 2025 05:05:49 +0000
Message-ID: <401633.patch.6be2a985a991@nixpkgs.nixlore.dev>
In-Reply-To: <401633@nixpkgs.nixlore.dev>
References: <401633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401633/commits/6be2a985a991576d39ca20a4c66053ae0c6652bd
X-GitHub-Login: Andrew15-5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The documentation used incorrect units for describing different
virtualisation/image related options, mainly megabytes instead of mebibytes.
---
 .../images/makediskimage.section.md            |  2 +-
 nixos/lib/make-disk-image.nix                  | 18 +++++++++++-------
 nixos/lib/make-multi-disk-zfs-image.nix        |  6 +++---
 nixos/lib/make-single-disk-zfs-image.nix       |  6 +++---
 nixos/maintainers/scripts/ec2/amazon-image.nix |  6 +++---
 .../scripts/openstack/openstack-image-zfs.nix  |  8 ++++----
 .../virtualisation/disk-size-option.nix        |  2 +-
 nixos/modules/virtualisation/hyperv-image.nix  |  2 +-
 nixos/modules/virtualisation/oci-image.nix     |  2 +-
 nixos/modules/virtualisation/qemu-vm.nix       |  6 +++---
 .../virtualisation/virtualbox-image.nix        |  2 +-
 pkgs/build-support/vm/default.nix              |  4 ++--
 12 files changed, 34 insertions(+), 30 deletions(-)

diff --git a/doc/build-helpers/images/makediskimage.section.md b/doc/build-helpers/images/makediskimage.section.md
index 6d9afccdbae5..94028b23bb1f 100644
--- a/doc/build-helpers/images/makediskimage.section.md
+++ b/doc/build-helpers/images/makediskimage.section.md
@@ -108,6 +108,6 @@ make-disk-image {
   diskSize = "auto";
   additionalSpace = "0M"; # Defaults to 512M.
   copyChannel = false;
-  memSize = 2048; # Qemu VM memory size in megabytes. Defaults to 1024M.
+  memSize = 2048; # Qemu VM memory size in mebibytes. Defaults to 1024M.
 }
 ```
diff --git a/nixos/lib/make-disk-image.nix b/nixos/lib/make-disk-image.nix
index 015d7e4dbe53..7b5fa67e8d05 100644
--- a/nixos/lib/make-disk-image.nix
+++ b/nixos/lib/make-disk-image.nix
@@ -96,19 +96,23 @@
   # The NixOS configuration to be installed onto the disk image.
   config,
 
-  # The size of the disk, in megabytes.
+  # The size of the disk, in mebibytes.
   # if "auto" size is calculated based on the contents copied to it and
   #   additionalSpace is taken into account.
   diskSize ? "auto",
 
   # additional disk space to be added to the image if diskSize "auto"
-  # is used
+  # is used.
+  # Represents number of bytes, capital binary prefix without whitespace and
+  # "iB" can be used (e.g., "1K", "1M").
   additionalSpace ? "512M",
 
-  # size of the boot partition, is only used if partitionTableType is
-  # either "efi" or "hybrid"
-  # This will be undersized slightly, as this is actually the offset of
-  # the end of the partition. Generally it will be 1MiB smaller.
+  # Size of the boot partition, is only used if partitionTableType is either
+  # "efi" or "hybrid".
+  # Represents number of bytes, capital binary prefix without whitespace and
+  # "iB" can be used (e.g., "1K", "1M").
+  # This will be undersized slightly, as this is actually the offset of the end
+  # of the partition. Generally it will be 1 MiB smaller.
   bootSize ? "256M",
 
   # The files and directories to be placed in the target file system.
@@ -152,7 +156,7 @@
   # Shell code executed after the VM has finished.
   postVM ? "",
 
-  # Guest memory size
+  # Guest memory size in mebibytes.
   memSize ? 1024,
 
   # Copy the contents of the Nix store to the root of the image and
diff --git a/nixos/lib/make-multi-disk-zfs-image.nix b/nixos/lib/make-multi-disk-zfs-image.nix
index 62937d50139c..47079a0f7ff0 100644
--- a/nixos/lib/make-multi-disk-zfs-image.nix
+++ b/nixos/lib/make-multi-disk-zfs-image.nix
@@ -30,10 +30,10 @@
   # The NixOS configuration to be installed onto the disk image.
   config,
 
-  # size of the FAT boot disk, in megabytes.
+  # size of the FAT boot disk, in mebibytes.
   bootSize ? 1024,
 
-  # The size of the root disk, in megabytes.
+  # The size of the root disk, in mebibytes.
   rootSize ? 2048,
 
   # The name of the ZFS pool
@@ -74,7 +74,7 @@
   # Shell code executed after the VM has finished.
   postVM ? "",
 
-  # Guest memory size
+  # Guest memory size, in mebibytes.
   memSize ? 1024,
 
   name ? "nixos-disk-image",
diff --git a/nixos/lib/make-single-disk-zfs-image.nix b/nixos/lib/make-single-disk-zfs-image.nix
index b41a5d37b0aa..a8ed725a0383 100644
--- a/nixos/lib/make-single-disk-zfs-image.nix
+++ b/nixos/lib/make-single-disk-zfs-image.nix
@@ -19,13 +19,13 @@
   # The NixOS configuration to be installed onto the disk image.
   config,
 
-  # size of the FAT partition, in megabytes.
+  # size of the FAT partition, in mebibytes.
   bootSize ? 1024
 
-  , # memory allocated for virtualized build instance
+  , # memory allocated for virtualized build instance, in mebibytes.
   memSize ? 1024,
 
-  # The size of the root partition, in megabytes.
+  # The size of the root partition, in mebibytes.
   rootSize ? 2048,
 
   # The name of the ZFS pool
diff --git a/nixos/maintainers/scripts/ec2/amazon-image.nix b/nixos/maintainers/scripts/ec2/amazon-image.nix
index d5b23d8a65f6..8f853149411f 100644
--- a/nixos/maintainers/scripts/ec2/amazon-image.nix
+++ b/nixos/maintainers/scripts/ec2/amazon-image.nix
@@ -83,7 +83,7 @@ in
 
   # Use a priority just below mkOptionDefault (1500) instead of lib.mkDefault
   # to avoid breaking existing configs using that.
-  config.virtualisation.diskSize = lib.mkOverride 1490 (3 * 1024);
+  config.virtualisation.diskSize = lib.mkOverride 1490 (3 * 1024); # MiB
   config.virtualisation.diskSizeAutoSupported = !config.ec2.zfs.enable;
 
   config.system.nixos.tags = [ "amazon" ];
@@ -117,9 +117,9 @@ in
 
         includeChannel = true;
 
-        bootSize = 1000; # 1G is the minimum EBS volume
+        bootSize = 1000; # 1000 MiB is the minimum EBS volume
 
-        rootSize = config.virtualisation.diskSize;
+        rootSize = config.virtualisation.diskSize; # MiB
         rootPoolProperties = {
           ashift = 12;
           autoexpand = "on";
diff --git a/nixos/maintainers/scripts/openstack/openstack-image-zfs.nix b/nixos/maintainers/scripts/openstack/openstack-image-zfs.nix
index 869d5a3c1fc3..1c720dec8ea8 100644
--- a/nixos/maintainers/scripts/openstack/openstack-image-zfs.nix
+++ b/nixos/maintainers/scripts/openstack/openstack-image-zfs.nix
@@ -76,7 +76,7 @@ in
 
     # Use a priority just below mkOptionDefault (1500) instead of lib.mkDefault
     # to avoid breaking existing configs using that.
-    virtualisation.diskSize = lib.mkOverride 1490 (8 * 1024);
+    virtualisation.diskSize = lib.mkOverride 1490 (8 * 1024); # MiB
     virtualisation.diskSizeAutoSupported = false;
 
     image.extension = cfg.format;
@@ -100,9 +100,9 @@ in
 
       includeChannel = copyChannel;
 
-      bootSize = 1000;
-      memSize = cfg.ramMB;
-      rootSize = config.virtualisation.diskSize;
+      bootSize = 1000; # MiB
+      memSize = cfg.ramMB; # MiB
+      rootSize = config.virtualisation.diskSize; # MiB
       rootPoolProperties = {
         ashift = 12;
         autoexpand = "on";
diff --git a/nixos/modules/virtualisation/disk-size-option.nix b/nixos/modules/virtualisation/disk-size-option.nix
index ea85682b0423..123146b2a818 100644
--- a/nixos/modules/virtualisation/disk-size-option.nix
+++ b/nixos/modules/virtualisation/disk-size-option.nix
@@ -18,7 +18,7 @@ in
       default = if config.virtualisation.diskSizeAutoSupported then "auto" else 1024;
       defaultText = lib.literalExpression "if virtualisation.diskSizeAutoSupported then \"auto\" else 1024";
       description = ''
-        The disk size in megabytes of the virtual machine.
+        The disk size in mebibytes of the virtual machine.
       '';
     };
   };
diff --git a/nixos/modules/virtualisation/hyperv-image.nix b/nixos/modules/virtualisation/hyperv-image.nix
index f292a60d71cd..ab0381c88804 100644
--- a/nixos/modules/virtualisation/hyperv-image.nix
+++ b/nixos/modules/virtualisation/hyperv-image.nix
@@ -55,7 +55,7 @@ in
   config = {
     # Use a priority just below mkOptionDefault (1500) instead of lib.mkDefault
     # to avoid breaking existing configs using that.
-    virtualisation.diskSize = lib.mkOverride 1490 (4 * 1024);
+    virtualisation.diskSize = lib.mkOverride 1490 (4 * 1024); # MiB
 
     system.nixos.tags = [ "hyperv" ];
     image.extension = "vhdx";
diff --git a/nixos/modules/virtualisation/oci-image.nix b/nixos/modules/virtualisation/oci-image.nix
index 1856b16f3d17..14e76689a1a5 100644
--- a/nixos/modules/virtualisation/oci-image.nix
+++ b/nixos/modules/virtualisation/oci-image.nix
@@ -17,7 +17,7 @@ in
   config = {
     # Use a priority just below mkOptionDefault (1500) instead of lib.mkDefault
     # to avoid breaking existing configs using that.
-    virtualisation.diskSize = lib.mkOverride 1490 (8 * 1024);
+    virtualisation.diskSize = lib.mkOverride 1490 (8 * 1024); # MiB
     virtualisation.diskSizeAutoSupported = false;
 
     system.nixos.tags = [ "oci" ];
diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
index 4772cedb4beb..8c725ca81f55 100644
--- a/nixos/modules/virtualisation/qemu-vm.nix
+++ b/nixos/modules/virtualisation/qemu-vm.nix
@@ -391,7 +391,7 @@ in
       type = types.ints.positive;
       default = 1024;
       description = ''
-        The memory size in megabytes of the virtual machine.
+        The memory size in mebibytes of the virtual machine.
       '';
     };
 
@@ -457,7 +457,7 @@ in
       default = [ ];
       description = ''
         Additional disk images to provide to the VM. The value is
-        a list of size in megabytes of each disk. These disks are
+        a list of size in mebibytes of each disk. These disks are
         writeable by the VM.
       '';
     };
@@ -1098,7 +1098,7 @@ in
         {
           assertion = pkgs.stdenv.hostPlatform.is32bit -> cfg.memorySize < 2047;
           message = ''
-            virtualisation.memorySize is above 2047, but qemu is only able to allocate 2047MB RAM on 32bit max.
+            virtualisation.memorySize is above 2047, but qemu is only able to allocate 2047 MiB RAM on 32bit max.
           '';
         }
         {
diff --git a/nixos/modules/virtualisation/virtualbox-image.nix b/nixos/modules/virtualisation/virtualbox-image.nix
index 17dfa17cfbbb..646bad6a7836 100644
--- a/nixos/modules/virtualisation/virtualbox-image.nix
+++ b/nixos/modules/virtualisation/virtualbox-image.nix
@@ -193,7 +193,7 @@ in
   config = {
     # Use a priority just below mkOptionDefault (1500) instead of lib.mkDefault
     # to avoid breaking existing configs using that.
-    virtualisation.diskSize = lib.mkOverride 1490 (50 * 1024);
+    virtualisation.diskSize = lib.mkOverride 1490 (50 * 1024); # MiB
 
     virtualbox.params = lib.mkMerge [
       (lib.mapAttrs (name: lib.mkDefault) {
diff --git a/pkgs/build-support/vm/default.nix b/pkgs/build-support/vm/default.nix
index 95923cace296..db82522b7c06 100644
--- a/pkgs/build-support/vm/default.nix
+++ b/pkgs/build-support/vm/default.nix
@@ -358,7 +358,7 @@ rec {
     will build the derivation `patchelf' inside a VM.  The attribute
     `preVM' can optionally contain a shell command to be evaluated
     *before* the VM is started (i.e., on the host).  The attribute
-    `memSize' specifies the memory size of the VM in megabytes,
+    `memSize' specifies the memory size of the VM in mebibytes,
     defaulting to 512.  The attribute `diskImage' can optionally
     specify a file system image to be attached to /dev/sda.  (Note
     that currently we expect the image to contain a filesystem, not a
@@ -1518,7 +1518,7 @@ rec {
     `extraPackages' specifies the names of additional packages from
     the distribution that should be included in the image; `packages'
     allows the entire set of packages to be overridden; and `size'
-    sets the size of the disk in megabytes.  E.g.,
+    sets the size of the disk in mebibytes.  E.g.,
     `diskImageFuns.ubuntu1004x86_64 { extraPackages = ["firefox"];
     size = 8192; }' builds an 8 GiB image containing Firefox in
     addition to the default packages.
