From: "Clemens Fruhwirth" <clemens@endorphin.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qemu-guest: Remove hwclock workaround as it breaks xtime on VMs.
Date: Sun, 24 Dec 2023 17:15:36 +0000
Message-ID: <276507.patch.82d48bb4f9ee@nixpkgs.nixlore.dev>
In-Reply-To: <276507@nixpkgs.nixlore.dev>
References: <276507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276507/commits/82d48bb4f9ee338f30342a2874455d3d02e6c389
X-GitHub-Login: clefru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/profiles/qemu-guest.nix | 8 --------
 1 file changed, 8 deletions(-)

diff --git a/nixos/modules/profiles/qemu-guest.nix b/nixos/modules/profiles/qemu-guest.nix
index 8b3df97ae0db..64704e6bb369 100644
--- a/nixos/modules/profiles/qemu-guest.nix
+++ b/nixos/modules/profiles/qemu-guest.nix
@@ -6,12 +6,4 @@
 {
   boot.initrd.availableKernelModules = [ "virtio_net" "virtio_pci" "virtio_mmio" "virtio_blk" "virtio_scsi" "9p" "9pnet_virtio" ];
   boot.initrd.kernelModules = [ "virtio_balloon" "virtio_console" "virtio_rng" ];
-
-  boot.initrd.postDeviceCommands = lib.mkIf (!config.boot.initrd.systemd.enable)
-    ''
-      # Set the system time from the hardware clock to work around a
-      # bug in qemu-kvm > 1.5.2 (where the VM clock is initialised
-      # to the *boot time* of the host).
-      hwclock -s
-    '';
 }
