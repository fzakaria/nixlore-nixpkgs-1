From: "Happy River" <happyriver93@runbox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] modules/virtualisation/linode-image: Refer to disks by label
Date: Thu, 12 Jun 2025 16:48:59 +0000
Message-ID: <416192.patch.26c89061defd@nixpkgs.nixlore.dev>
In-Reply-To: <416192@nixpkgs.nixlore.dev>
References: <416192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416192/commits/26c89061defdf737f567f30e6f5799f25c6fbca4
X-GitHub-Login: happy-river
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/linode-config.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/virtualisation/linode-config.nix b/nixos/modules/virtualisation/linode-config.nix
index a6dbe4cbb8f0..f1dd68ff809d 100644
--- a/nixos/modules/virtualisation/linode-config.nix
+++ b/nixos/modules/virtualisation/linode-config.nix
@@ -36,11 +36,11 @@ with lib;
 
   fileSystems."/" = {
     fsType = "ext4";
-    device = "/dev/sda";
+    device = "/dev/disk/by-label/nixos";
     autoResize = true;
   };
 
-  swapDevices = mkDefault [ { device = "/dev/sdb"; } ];
+  swapDevices = mkDefault [ { label = "linode-swap"; } ];
 
   # Enable LISH and Linode Booting w/ GRUB
   boot = {
