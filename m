From: "Arian van Putten" <arian.vanputten@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] simplify
Date: Sun, 06 Oct 2024 20:26:32 +0000
Message-ID: <346940.patch.d4289688b16f@nixpkgs.nixlore.dev>
In-Reply-To: <346940@nixpkgs.nixlore.dev>
References: <346940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346940/commits/d4289688b16f5dc8e07e789ba65fd6ad057029cb
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/image/amazon.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/nixos/modules/image/amazon.nix b/nixos/modules/image/amazon.nix
index ce6e4026cb1d..44c7b26f221f 100644
--- a/nixos/modules/image/amazon.nix
+++ b/nixos/modules/image/amazon.nix
@@ -110,10 +110,7 @@ in
           mkdir -p $mountPoint/boot
           mount /dev/vda1 $mountPoint/boot
 
-          export HOME=$TMPDIR
-          ls -la $mountPoint/nix/var/nix/profiles
-
-          NIXOS_INSTALL_BOOTLOADER=1 nixos-enter --root $mountPoint -- ${config.system.build.toplevel}/bin/switch-to-configuration boot
+          HOME=$TMPDIR NIXOS_INSTALL_BOOTLOADER=1 nixos-enter --root $mountPoint -- ${config.system.build.toplevel}/bin/switch-to-configuration boot
         ''
     );
   };
