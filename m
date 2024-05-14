From: "Aron Novak" <AronNovak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Always use "nodev" for Grub to not fail on NVMe-powered AWS EC2 instances
Date: Tue, 14 May 2024 11:24:21 +0000
Message-ID: <311633.patch.918e42a081a4@nixpkgs.nixlore.dev>
In-Reply-To: <311633@nixpkgs.nixlore.dev>
References: <311633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311633/commits/918e42a081a4cba82d1b02fcfec0cfa7db1a91c0
X-GitHub-Login: AronNovak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It should be carefully considered if the `efi` condition was really needed, so far seemingly it's not optimal.
---
 nixos/modules/virtualisation/amazon-image.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/virtualisation/amazon-image.nix b/nixos/modules/virtualisation/amazon-image.nix
index 77730178422c..d1e8d3548cef 100644
--- a/nixos/modules/virtualisation/amazon-image.nix
+++ b/nixos/modules/virtualisation/amazon-image.nix
@@ -59,7 +59,7 @@ in
     # boot.
     boot.blacklistedKernelModules = [ "nouveau" "xen_fbfront" ];
 
-    boot.loader.grub.device = if cfg.efi then "nodev" else "/dev/xvda";
+    boot.loader.grub.device = "nodev";
     boot.loader.grub.efiSupport = cfg.efi;
     boot.loader.grub.efiInstallAsRemovable = cfg.efi;
     boot.loader.timeout = 1;
