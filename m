From: "codgician" <15964984+codgician@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] azure-common: remove bootloader timeout since we can access serial console now
Date: Fri, 09 Aug 2024 17:55:29 +0000
Message-ID: <333508.patch.88c5242599db@nixpkgs.nixlore.dev>
In-Reply-To: <333508@nixpkgs.nixlore.dev>
References: <333508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333508/commits/88c5242599db9fe3e4c50466a58b972a2c339e5d
X-GitHub-Login: codgician
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/azure-common.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/nixos/modules/virtualisation/azure-common.nix b/nixos/modules/virtualisation/azure-common.nix
index ee81a3c70968..cdb848950dc2 100644
--- a/nixos/modules/virtualisation/azure-common.nix
+++ b/nixos/modules/virtualisation/azure-common.nix
@@ -33,14 +33,9 @@ in
 
     # Generate a GRUB menu.
     boot.loader.grub.device = "/dev/sda";
-    boot.loader.timeout = 0;
 
     boot.growPartition = true;
 
-    # Don't put old configurations in the GRUB menu.  The user has no
-    # way to select them anyway.
-    boot.loader.grub.configurationLimit = 0;
-
     fileSystems."/" = {
       device = "/dev/disk/by-label/nixos";
       fsType = "ext4";
