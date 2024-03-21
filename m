From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] digital-ocean: no longer disable multiple nixos generations in bootloader
Date: Thu, 21 Mar 2024 07:37:08 +0000
Message-ID: <297640.patch.3f71d1bc02b6@nixpkgs.nixlore.dev>
In-Reply-To: <297640@nixpkgs.nixlore.dev>
References: <297640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297640/commits/3f71d1bc02b6100222e440a6ad0571d8e0db4896
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since digitalocean has a recovery console it's possible to boot
into an old generation.
---
 nixos/modules/virtualisation/digital-ocean-config.nix | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

diff --git a/nixos/modules/virtualisation/digital-ocean-config.nix b/nixos/modules/virtualisation/digital-ocean-config.nix
index 9c8ee94a71df..ea297e0c23a7 100644
--- a/nixos/modules/virtualisation/digital-ocean-config.nix
+++ b/nixos/modules/virtualisation/digital-ocean-config.nix
@@ -41,11 +41,7 @@ with lib;
         kernelParams = [ "console=ttyS0" "panic=1" "boot.panic_on_fail" ];
         initrd.kernelModules = [ "virtio_scsi" ];
         kernelModules = [ "virtio_pci" "virtio_net" ];
-        loader.grub = {
-          devices = lib.mkDefault ["/dev/vda"];
-          timeout = 0;
-          grub.configurationLimit = 0;
-        };
+        loader.grub.devices = lib.mkDefault ["/dev/vda"];
       };
       services.openssh = {
         enable = mkDefault true;
