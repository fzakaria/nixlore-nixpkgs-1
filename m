From: "Jordan McCallum" <jordan.mccallum@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] add filesystem option and use it
Date: Fri, 24 May 2024 08:02:30 +0000
Message-ID: <314219.patch.d99efc703529@nixpkgs.nixlore.dev>
In-Reply-To: <314219@nixpkgs.nixlore.dev>
References: <314219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314219/commits/d99efc7035294a81af0798bf7054340f56a550b4
X-GitHub-Login: apt-install-coffee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/qemu-vm.nix | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
index 3b81cfaf2b8c..4c588e1b88ba 100644
--- a/nixos/modules/virtualisation/qemu-vm.nix
+++ b/nixos/modules/virtualisation/qemu-vm.nix
@@ -49,6 +49,11 @@ let
         description = "A name for the drive. Must be unique in the drives list. Not passed to qemu.";
       };
 
+      rootFilesystem = mkOption {
+        type = types.str;
+        description - "The filesystem used to format this drive";
+      };
+
     };
 
   };
@@ -91,14 +96,14 @@ let
 
       set -e
 
-      # Create an empty ext4 filesystem image. A filesystem image does not
+      # Create an empty filesystem image. A filesystem image does not
       # contain a partition table but just a filesystem.
       createEmptyFilesystemImage() {
         local name=$1
         local size=$2
         local temp=$(mktemp)
         ${qemu}/bin/qemu-img create -f raw "$temp" "$size"
-        ${hostPkgs.e2fsprogs}/bin/mkfs.ext4 -L ${rootFilesystemLabel} "$temp"
+        ${hostPkgs.e2fsprogs}/bin/mkfs.${rootFilesystem} -L ${rootFilesystemLabel} "$temp"
         ${qemu}/bin/qemu-img convert -f raw -O qcow2 "$temp" "$name"
         rm "$temp"
       }
@@ -1231,7 +1236,7 @@ in
           fsType = "tmpfs";
         } else {
           device = cfg.rootDevice;
-          fsType = "ext4";
+          fsType = rootFilesystem;
         });
         "/tmp" = lib.mkIf config.boot.tmp.useTmpfs {
           device = "tmpfs";
@@ -1327,6 +1332,7 @@ in
       [ (isEnabled "VIRTIO_BLK")
         (isEnabled "VIRTIO_PCI")
         (isEnabled "VIRTIO_NET")
+        (isEnabled "BCACHEFS_FS")
         (isEnabled "EXT4_FS")
         (isEnabled "NET_9P_VIRTIO")
         (isEnabled "9P_FS")
