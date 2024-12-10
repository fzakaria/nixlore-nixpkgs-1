From: "Michael Jenny" <michael.jenny@projekt-und-partner.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/44] --amend
Date: Tue, 10 Dec 2024 14:18:09 +0000
Message-ID: <363935.patch.cc00e0832310@nixpkgs.nixlore.dev>
In-Reply-To: <363935@nixpkgs.nixlore.dev>
References: <363935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363935/commits/cc00e0832310bbae4b0071c8e01eec550ee36b10
X-GitHub-Login: prinzdezibel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/lib/make-disk-image.nix | 27 ++++++++++++++++++---------
 1 file changed, 18 insertions(+), 9 deletions(-)

diff --git a/nixos/lib/make-disk-image.nix b/nixos/lib/make-disk-image.nix
index aed681e0540a..6c1d1fa207b8 100644
--- a/nixos/lib/make-disk-image.nix
+++ b/nixos/lib/make-disk-image.nix
@@ -400,6 +400,9 @@ let format' = format; in let
     for ((i = 0; i < ''${#targets_[@]}; i++)); do
       source="''${sources_[$i]}"
       target="''${targets_[$i]}"
+      echo "source $source"
+      echo "target $root/$target" 
+      echo "--"
       mode="''${modes_[$i]}"
 
       if [ -n "$mode" ]; then
@@ -584,30 +587,36 @@ let format' = format; in let
       mountPoint=/mnt
       mkdir $mountPoint
       mount $rootDisk $mountPoint
-
+      
+      # Fix activation error (not related to PR)
+      mkdir $mountPoint/run
+      mount -t tmpfs -o "mode=755" none $mountPoint/run
+      mkdir $mountPoint/run/current-system
+      ln -s ${config.system.build.etc}/etc $mountPoint/run/current-system/etc
+      
       # Create the ESP and mount it. Unlike e2fsprogs, mkfs.vfat doesn't support an
       # '-E offset=X' option, so we can't do this outside the VM.
       ${lib.optionalString (partitionTableType == "efi" || partitionTableType == "hybrid") ''
-        mkdir -p /mnt/boot
+        mkdir -p $mountPoint/boot
         mkfs.vfat -n ESP /dev/vda1
-        mount /dev/vda1 /mnt/boot
+        mount /dev/vda1 $mountPoint/boot
 
         ${lib.optionalString touchEFIVars "mount -t efivarfs efivarfs /sys/firmware/efi/efivars"}
       ''}
       ${lib.optionalString (partitionTableType == "efixbootldr") ''
-        mkdir -p /mnt/{boot,efi}
+        mkdir -p $mountPoint/{boot,efi}
         mkfs.vfat -n ESP /dev/vda1
         mkfs.vfat -n BOOT /dev/vda2
-        mount /dev/vda1 /mnt/efi
-        mount /dev/vda2 /mnt/boot
+        mount /dev/vda1 $mountPoint/efi
+        mount /dev/vda2 $mountPoint/boot
 
         ${lib.optionalString touchEFIVars "mount -t efivarfs efivarfs /sys/firmware/efi/efivars"}
       ''}
 
       # Install a configuration.nix
-      mkdir -p /mnt/etc/nixos
+      mkdir -p $mountPoint/etc/nixos
       ${lib.optionalString (configFile != null) ''
-        cp ${configFile} /mnt/etc/nixos/configuration.nix
+        cp ${configFile} $mountPoint/etc/nixos/configuration.nix
       ''}
 
       ${lib.optionalString installBootLoader ''
@@ -648,7 +657,7 @@ let format' = format; in let
         fi
       done
 
-      umount -R /mnt
+      umount -R $mountPoint
 
       # Make sure resize2fs works. Note that resize2fs has stricter criteria for resizing than a normal
       # mount, so the `-c 0` and `-i 0` don't affect it. Setting it to `now` doesn't produce deterministic
