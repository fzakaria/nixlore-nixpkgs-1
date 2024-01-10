From: "Cezary Siwek" <cezary.siwek@looprobots.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/modules/installer/cd-dvd/iso-image: improved grub and media contents config
Date: Wed, 10 Jan 2024 08:47:03 +0000
Message-ID: <279994.patch.4dd3bc0003e8@nixpkgs.nixlore.dev>
In-Reply-To: <279994@nixpkgs.nixlore.dev>
References: <279994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279994/commits/4dd3bc0003e8efeaff7d66a3b972bf7f316076f0
X-GitHub-Login: gray-heron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/installer/cd-dvd/iso-image.nix | 61 +++++++++++++++++++-
 1 file changed, 58 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/installer/cd-dvd/iso-image.nix b/nixos/modules/installer/cd-dvd/iso-image.nix
index 63abf88cab09..ebeab990d994 100644
--- a/nixos/modules/installer/cd-dvd/iso-image.nix
+++ b/nixos/modules/installer/cd-dvd/iso-image.nix
@@ -422,6 +422,18 @@ let
       echo "If you see this message, your EFI system doesn't support this feature."
       echo ""
     }
+
+    ${lib.concatStrings
+      (
+        map
+        ({name, class, body}: ''
+          menuentry '${name}' --class ${class} {
+            ${body}
+          }
+        '')
+        config.isoImage.grubExtraMenus
+      )}
+
     menuentry 'Shutdown' --class shutdown {
       halt
     }
@@ -443,6 +455,16 @@ let
       mkdir -p ./EFI/BOOT
       cp -rp "${efiDir}"/EFI/BOOT/{grub.cfg,*.EFI,*.efi} ./EFI/BOOT
 
+      ${lib.concatStrings
+        (
+          map
+          ({source, target}: ''
+            mkdir -p ./`dirname ./${target}`
+            cp -rp ${source} ./${target}
+          '')
+          config.isoImage.bootContents
+        )}
+
       # Rewrite dates for everything in the FS
       find . -exec touch --date=2000-01-01 {} +
 
@@ -459,11 +481,11 @@ let
       mkfs.vfat --invariant -i 12345678 -n EFIBOOT "$out"
 
       # Force a fixed order in mcopy for better determinism, and avoid file globbing
-      for d in $(find EFI -type d | sort); do
+      for d in $(find -type d | tail -n +2 | sort); do
         faketime "2000-01-01 00:00:00" mmd -i "$out" "::/$d"
       done
 
-      for f in $(find EFI -type f | sort); do
+      for f in $(find -type f | sort); do
         mcopy -pvm -i "$out" "$f" "::/$f"
       done
 
@@ -540,7 +562,20 @@ in
       '';
       description = ''
         This option lists files to be copied to fixed locations in the
-        generated ISO image.
+        main data partition of the generated ISO image.
+      '';
+    };
+
+    isoImage.bootContents = lib.mkOption {
+      default = [];
+      example = lib.literalExpression ''
+        [ { source = ./your-custom-efi-app.efi;
+            target = "EFI/boot/your-custom-efi-app.efi";
+        } ]
+      '';
+      description = ''
+        This option lists files to be copied to fixed locations in the
+        El-Torito boot catalog.
       '';
     };
 
@@ -626,6 +661,26 @@ in
       '';
     };
 
+    isoImage.grubExtraMenus = lib.mkOption {
+      default = [];
+      type = lib.types.listOf (lib.types.submodule {
+        options.name = lib.mkOption {
+          description = "Label of the option on the GRUB menu.";
+          type = lib.types.str;
+        };
+
+        options.class = lib.mkOption {
+          description = "Class of the option in the GRUB menu (i.e. `settings`)";
+          type = lib.types.str;
+        };
+
+        options.body = lib.mkOption {
+          description = "GRUB script to be executed when the option is selected";
+          type = lib.types.str;
+        };
+      });
+    };
+
     isoImage.syslinuxTheme = lib.mkOption {
       default = ''
         MENU TITLE ${config.system.nixos.distroName}
