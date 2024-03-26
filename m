From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/boot: hint nixos-rebuild build-vm-with-bootloader
Date: Tue, 26 Mar 2024 10:46:40 +0000
Message-ID: <299151.patch.bba96255abf7@nixpkgs.nixlore.dev>
In-Reply-To: <299151@nixpkgs.nixlore.dev>
References: <299151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299151/commits/bba96255abf7e182cc2d7fbb6c51ff79e77825a0
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

as that is one of the last boot methods that doesn't support initrd secrets
---
 nixos/modules/system/boot/stage-1.nix | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/system/boot/stage-1.nix b/nixos/modules/system/boot/stage-1.nix
index 02a3f5113cc0..9c8a66fe183c 100644
--- a/nixos/modules/system/boot/stage-1.nix
+++ b/nixos/modules/system/boot/stage-1.nix
@@ -699,16 +699,18 @@ in
             (builtins.isString source && hasPrefix builtins.storeDir source))
           (attrValues config.boot.initrd.secrets);
         message = ''
-          boot.loader.initrd.secrets values must be unquoted paths when
-          using a bootloader that doesn't natively support initrd
-          secrets, e.g.:
+          boot.loader.initrd.secrets values must be unquoted paths
+          when using a bootloader that doesn't natively support initrd secrets, e.g.:
 
             boot.initrd.secrets = {
               "/etc/secret" = /path/to/secret;
             };
 
-          Note that this will result in all secrets being stored
-          world-readable in the Nix store!
+          Note that this will result in all secrets being stored  world-readable in the Nix store!
+
+          If you are receiving this error by running `nixos-rebuild build-vm`,
+          you want to use `nixos-rebuild build-vm-with-bootloader` instead
+          to build a vm with a bootloader that supports initrd secrets.
         '';
       }
     ];
