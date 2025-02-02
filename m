From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/amazon-image: fix eval
Date: Sun, 02 Feb 2025 12:31:12 +0000
Message-ID: <378799.patch.c0e2fbbcad69@nixpkgs.nixlore.dev>
In-Reply-To: <378799@nixpkgs.nixlore.dev>
References: <378799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378799/commits/c0e2fbbcad694e99e22dd3f099b2b8288b0ae750
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/amazon-image.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/virtualisation/amazon-image.nix b/nixos/modules/virtualisation/amazon-image.nix
index ed12029fc5c7..d49eb8246d0f 100644
--- a/nixos/modules/virtualisation/amazon-image.nix
+++ b/nixos/modules/virtualisation/amazon-image.nix
@@ -28,18 +28,18 @@ in
 
     boot.growPartition = true;
 
-    fileSystems."/" = mkIf (!cfg.zfs.enable) lib.mkDefault {
+    fileSystems."/" = mkIf (!cfg.zfs.enable) (lib.mkDefault {
       device = "/dev/disk/by-label/nixos";
       fsType = "ext4";
       autoResize = true;
-    };
+    });
 
-    fileSystems."/boot" = mkIf (cfg.efi || cfg.zfs.enable) lib.mkDefault {
+    fileSystems."/boot" = mkIf (cfg.efi || cfg.zfs.enable) (lib.mkDefault {
       # The ZFS image uses a partition labeled ESP whether or not we're
       # booting with EFI.
       device = "/dev/disk/by-label/ESP";
       fsType = "vfat";
-    };
+    });
 
     services.zfs.expandOnBoot = mkIf cfg.zfs.enable "all";
 
