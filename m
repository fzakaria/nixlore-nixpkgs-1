From: "Linus Heckemann" <git@sphalerite.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/41] Introduce option for SBAT file
Date: Mon, 11 Dec 2023 15:09:36 +0000
Message-ID: <273567.patch.4648aa2ef3dd@nixpkgs.nixlore.dev>
In-Reply-To: <273567@nixpkgs.nixlore.dev>
References: <273567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273567/commits/4648aa2ef3dd36cbf53160365baaac9bb854ecbe
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/installer/cd-dvd/iso-image.nix | 13 ++++++++++---
 nixos/modules/installer/cd-dvd/sbat.csv      |  2 --
 2 files changed, 10 insertions(+), 5 deletions(-)
 delete mode 100644 nixos/modules/installer/cd-dvd/sbat.csv

diff --git a/nixos/modules/installer/cd-dvd/iso-image.nix b/nixos/modules/installer/cd-dvd/iso-image.nix
index aa1154914ae6..72bfef9bc806 100644
--- a/nixos/modules/installer/cd-dvd/iso-image.nix
+++ b/nixos/modules/installer/cd-dvd/iso-image.nix
@@ -201,13 +201,13 @@ let
       --cmdline init=${config.system.build.toplevel}/init\ ${escapeShellArg (toString config.boot.kernelParams)}
       --os-release ${config.system.build.etc}/os-release
       --stub ${pkgs.systemd}/lib/systemd/boot/efi/linuxx64.efi.stub
-      --sbat ${./sbat.csv}
+      --sbat ${config.secureboot.sbat}
     )
     ${pkgs.buildPackages.ukify}/lib/systemd/ukify "''${args[@]}"
   '';
 
   nomodesetCmdlineEfi = pkgs.runCommand "nomodeset.efi" {} ''
-    ${pkgs.buildPackages.ukify}/lib/systemd/ukify build --cmdline nomodeset --output $out --sbat ${./sbat.csv}
+    ${pkgs.buildPackages.ukify}/lib/systemd/ukify build --cmdline nomodeset --output $out --sbat ${config.secureboot.sbat}
   '';
 
 
@@ -349,7 +349,7 @@ let
     # Make our own efi program, we can't rely on "grub-install" since it seems to
     # probe for devices, even with --skip-fs-probe.
     grub-mkimage \
-      --sbat=${./sbat.csv} \
+      --sbat=${config.secureboot.sbat} \
       --directory=${grubPkgs.grub2_efi}/lib/grub/${grubPkgs.grub2_efi.grubTarget} \
       -o $out/grub.efi \
       -p /EFI/boot \
@@ -818,6 +818,13 @@ in
       '';
     };
 
+    secureboot.sbat = mkOption {
+      type = types.pathInStore;
+      description = ''
+        Path to an SBAT CSV file which will be embedded in the signed GRUB binary.
+      '';
+    };
+
   };
 
   # store them in lib so we can mkImageMediaOverride the
diff --git a/nixos/modules/installer/cd-dvd/sbat.csv b/nixos/modules/installer/cd-dvd/sbat.csv
deleted file mode 100644
index 8c50305c1435..000000000000
--- a/nixos/modules/installer/cd-dvd/sbat.csv
+++ /dev/null
@@ -1,2 +0,0 @@
-sbat,1,SBAT Version,sbat,1,https://github.com/rhboot/shim/blob/main/SBAT.md
-shim,1,UEFI shim,shim,16,https://github.com/rhboot/shim
\ No newline at end of file
