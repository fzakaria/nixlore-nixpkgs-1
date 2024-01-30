From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] nixos/lib/make-disk-image: support System Management Mode
Date: Tue, 30 Jan 2024 06:01:11 +0000
Message-ID: <284925.patch.1458a84b7641@nixpkgs.nixlore.dev>
In-Reply-To: <284925@nixpkgs.nixlore.dev>
References: <284925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284925/commits/1458a84b7641556e31aec760586dee89dd3eef54
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/lib/make-disk-image.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/nixos/lib/make-disk-image.nix b/nixos/lib/make-disk-image.nix
index 1a33abd01ea1..58504f9ba92b 100644
--- a/nixos/lib/make-disk-image.nix
+++ b/nixos/lib/make-disk-image.nix
@@ -132,6 +132,9 @@ To solve this, you can run `fdisk -l $image` and generate `dd if=$image of=$imag
 , # Whether to output have EFIVARS available in $out/efi-vars.fd and use it during disk creation
   touchEFIVars ? false
 
+, # Whether to enforce SMM in QEMU for EFI variables manipulation - this can break authenticated variables manipulation such as bootloader installation.
+  systemManagementModeEnforcement ? false
+
 , # OVMF firmware derivation
   OVMF ? pkgs.OVMF.fd
 
@@ -537,6 +540,11 @@ let format' = format; in let
         ++ lib.optionals touchEFIVars [
           "-drive if=pflash,format=raw,unit=1,file=$efiVars"
         ]
+        ++ lib.optionals systemManagementModeEnforcement [
+          "-machine type=q35,accel=kvm,smm=on"
+          # Ensure we require EFI firmware to go through SMM to touch secureboot variables (once setup is done)
+          "-global driver=cfi.pflash01,property=secure,value=on"
+        ]
       );
       inherit memSize;
     } ''
