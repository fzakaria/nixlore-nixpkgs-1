From: "Michael Jenny" <michael.jenny@projekt-und-partner.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 30/44] Ensure that file allocation tables always use 32 bit
Date: Tue, 10 Dec 2024 14:18:34 +0000
Message-ID: <363935.patch.4d7484fc2623@nixpkgs.nixlore.dev>
In-Reply-To: <363935@nixpkgs.nixlore.dev>
References: <363935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363935/commits/4d7484fc2623a62321bacfa9d36a80b8e9f7b0b5
X-GitHub-Login: prinzdezibel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/lib/make-disk-image.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/lib/make-disk-image.nix b/nixos/lib/make-disk-image.nix
index 08b142af7cdc..1cf44aa8deae 100644
--- a/nixos/lib/make-disk-image.nix
+++ b/nixos/lib/make-disk-image.nix
@@ -594,15 +594,15 @@ let format' = format; in let
       # '-E offset=X' option, so we can't do this outside the VM.
       ${lib.optionalString (partitionTableType == "efi" || partitionTableType == "hybrid") ''
         mkdir -p $mountPoint/boot
-        mkfs.vfat -n ESP /dev/vda1
+        mkfs.vfat -F 32 -n ESP /dev/vda1
         mount /dev/vda1 $mountPoint/boot
 
         ${lib.optionalString touchEFIVars "mount -t efivarfs efivarfs /sys/firmware/efi/efivars"}
       ''}
       ${lib.optionalString (partitionTableType == "efixbootldr") ''
         mkdir -p $mountPoint/{boot,efi}
-        mkfs.vfat -n ESP /dev/vda1
-        mkfs.vfat -n BOOT /dev/vda2
+        mkfs.vfat -F 32 -n ESP /dev/vda1
+        mkfs.vfat -F 32 -n BOOT /dev/vda2
         mount /dev/vda1 $mountPoint/efi
         mount /dev/vda2 $mountPoint/boot
 
