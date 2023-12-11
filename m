From: "Linus Heckemann" <git@sphalerite.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 40/41] And now we don't need to make the dirs ourselves
Date: Mon, 11 Dec 2023 15:09:56 +0000
Message-ID: <273567.patch.bd5983287aa9@nixpkgs.nixlore.dev>
In-Reply-To: <273567@nixpkgs.nixlore.dev>
References: <273567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273567/commits/bd5983287aa912c45afd6eb34b6b225d10c9fd5b
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../installer/cd-dvd/iso-image-secureboot.nix    | 16 ----------------
 1 file changed, 16 deletions(-)

diff --git a/nixos/modules/installer/cd-dvd/iso-image-secureboot.nix b/nixos/modules/installer/cd-dvd/iso-image-secureboot.nix
index 2818b960480f..674a55dce914 100644
--- a/nixos/modules/installer/cd-dvd/iso-image-secureboot.nix
+++ b/nixos/modules/installer/cd-dvd/iso-image-secureboot.nix
@@ -229,22 +229,6 @@ in
         EOF
       '';
     };
-    # overlayfs requires the mutable directories, but
-    # won't create them by itself.
-    boot.initrd.systemd.services.mkdir-rw-store = {
-      description = "Store Overlay Mutable Directories";
-      requiredBy = [ "sysroot-nix-store.mount" ];
-      before = [ "sysroot-nix-store.mount" ];
-      unitConfig.RequiresMountsFor = "/nix/.rw-store";
-      serviceConfig = {
-        Type = "oneshot";
-        RemainAfterExit = true;
-      };
-      script = ''
-        mkdir -p /nix/.rw-store/{work,store}
-      '';
-    };
-
     boot.loader.grub.enable = false;
 
     lib.isoFileSystems = mkImageMediaOverride {
