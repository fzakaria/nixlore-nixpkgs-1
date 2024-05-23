From: "Arian van Putten" <arian.vanputten@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/amazon-image: do not force-load xen-blkfront kernel module
Date: Thu, 23 May 2024 09:06:12 +0000
Message-ID: <313933.patch.20f01aa76c87@nixpkgs.nixlore.dev>
In-Reply-To: <313933@nixpkgs.nixlore.dev>
References: <313933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313933/commits/20f01aa76c8723300179f1ee94d43d9d8f2452da
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Most AWS instances use Nitro Hypervisor these days which
expose EBS volumes as nvme disks.

And even on previous-generation instances that still use Xen
(like T2) the  xen-blkfront module will be loaded automatically
due to the presence of a modalias.

This fixes #46881
---
 nixos/modules/virtualisation/amazon-image.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/modules/virtualisation/amazon-image.nix b/nixos/modules/virtualisation/amazon-image.nix
index 77730178422c..a9ba24b3966e 100644
--- a/nixos/modules/virtualisation/amazon-image.nix
+++ b/nixos/modules/virtualisation/amazon-image.nix
@@ -49,7 +49,6 @@ in
     boot.extraModulePackages = [
       config.boot.kernelPackages.ena
     ];
-    boot.initrd.kernelModules = [ "xen-blkfront" ];
     boot.initrd.availableKernelModules = [ "nvme" ];
     boot.kernelParams = [ "console=ttyS0,115200n8" "random.trust_cpu=on" ];
 
