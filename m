From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/tests/installer: switch ZFS root test to UEFI Boot
Date: Mon, 23 Oct 2023 16:47:55 +0000
Message-ID: <262977.patch.583f17cdf8ac@nixpkgs.nixlore.dev>
In-Reply-To: <262977@nixpkgs.nixlore.dev>
References: <262977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262977/commits/583f17cdf8ace63d41387246b8783d8726b47afb
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Legacy BIOS is increasingly rare thankfully, we switch to UEFI Boot
as our baseline.
---
 nixos/tests/installer.nix | 18 +++++++++++++-----
 1 file changed, 13 insertions(+), 5 deletions(-)

diff --git a/nixos/tests/installer.nix b/nixos/tests/installer.nix
index 5111cedf9256..f02a879a4d2b 100644
--- a/nixos/tests/installer.nix
+++ b/nixos/tests/installer.nix
@@ -665,6 +665,9 @@ in {
 
   # zfs on / with swap
   zfsroot = makeInstallerTest "zfs-root" {
+    bootLoader = "grub";
+    grubUseEfi = true;
+
     extraInstallerConfig = {
       boot.supportedFilesystems = [ "zfs" ];
     };
@@ -681,18 +684,23 @@ in {
 
     createPartitions = ''
       machine.succeed(
-          "flock /dev/vda parted --script /dev/vda -- mklabel msdos"
-          + " mkpart primary linux-swap 1M 1024M"
-          + " mkpart primary 1024M -1s",
+          "flock /dev/vda parted --script /dev/vda -- mklabel gpt"
+          + " mkpart ESP fat32 1M 100M"  # /boot
+          + " set 1 boot on"
+          + " mkpart primary linux-swap 100M 1024M"
+          + " mkpart primary 1024M 100%", # /
           "udevadm settle",
-          "mkswap /dev/vda1 -L swap",
+          "mkswap /dev/vda2 -L swap",
           "swapon -L swap",
-          "zpool create rpool /dev/vda2",
+          "zpool create rpool /dev/vda3",
           "zfs create -o mountpoint=legacy rpool/root",
           "mount -t zfs rpool/root /mnt",
           "zfs create -o mountpoint=legacy rpool/root/usr",
           "mkdir /mnt/usr",
           "mount -t zfs rpool/root/usr /mnt/usr",
+          "mkfs.vfat -n BOOT /dev/vda1",
+          "mkdir -p /mnt/boot",
+          "mount LABEL=BOOT /mnt/boot",
           "udevadm settle",
       )
     '';
