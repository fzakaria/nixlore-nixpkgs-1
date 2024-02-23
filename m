From: "nikstur" <nikstur@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] nixos/qemu-vm: fsck ESP
Date: Fri, 23 Feb 2024 00:02:18 +0000
Message-ID: <290730.patch.b7b90d04551c@nixpkgs.nixlore.dev>
In-Reply-To: <290730@nixpkgs.nixlore.dev>
References: <290730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290730/commits/b7b90d04551c5dd2fd99b924bc0bde860a4cb72f
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The ESP is a writable vfat filesystem that can be fscked like any other
fs thus we should stick to the default.
---
 nixos/modules/virtualisation/qemu-vm.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
index 215e5f2b9cf5..0c63b640c389 100644
--- a/nixos/modules/virtualisation/qemu-vm.nix
+++ b/nixos/modules/virtualisation/qemu-vm.nix
@@ -1242,7 +1242,6 @@ in
         "/boot" = lib.mkIf (cfg.useBootLoader && cfg.bootPartition != null) {
           device = cfg.bootPartition;
           fsType = "vfat";
-          noCheck = true; # fsck fails on a r/o filesystem
         };
       }
     ];
