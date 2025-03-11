From: "martin" <martincharles07@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fix partNum calculation
Date: Tue, 11 Mar 2025 21:01:08 +0000
Message-ID: <389087.patch.688efc7daaa9@nixpkgs.nixlore.dev>
In-Reply-To: <389087@nixpkgs.nixlore.dev>
References: <389087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389087/commits/688efc7daaa946f322bd017897e02515f8e95c09
X-GitHub-Login: 0xcaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/installer/sd-card/sd-image.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/installer/sd-card/sd-image.nix b/nixos/modules/installer/sd-card/sd-image.nix
index 617f10edddf6..9f52f47da7ef 100644
--- a/nixos/modules/installer/sd-card/sd-image.nix
+++ b/nixos/modules/installer/sd-card/sd-image.nix
@@ -284,7 +284,7 @@ in
         # Figure out device names for the boot device and root filesystem.
         rootPart=$(${pkgs.util-linux}/bin/findmnt -n -o SOURCE /)
         bootDevice=$(lsblk -npo PKNAME $rootPart)
-        partNum=$(lsblk -npo MAJ:MIN $rootPart | ${pkgs.gawk}/bin/awk -F: '{print $2}')
+        partNum=$(lsblk -no NAME $rootPart | ${pkgs.gawk}/bin/awk '{sub(/.*[^0-9]/, ""); print}')
 
         # Resize the root partition and the filesystem to fit the disk
         echo ",+," | sfdisk -N$partNum --no-reread $bootDevice
