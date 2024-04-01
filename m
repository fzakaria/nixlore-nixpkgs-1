From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/qemu-vm: split up the "keep EFI variables from system image" logic
Date: Mon, 01 Apr 2024 18:41:50 +0000
Message-ID: <300757.patch.15d95c7b7451@nixpkgs.nixlore.dev>
In-Reply-To: <300757@nixpkgs.nixlore.dev>
References: <300757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300757/commits/15d95c7b7451d3bfa2fec0389c02f3e8a9c35f60
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/qemu-vm.nix | 9 ++++++++-
 nixos/tests/installer.nix                | 1 +
 2 files changed, 9 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
index 6f45c9b657c8..a8e5db4f8a5b 100644
--- a/nixos/modules/virtualisation/qemu-vm.nix
+++ b/nixos/modules/virtualisation/qemu-vm.nix
@@ -186,7 +186,7 @@ let
         NIX_EFI_VARS=$(readlink -f "''${NIX_EFI_VARS:-${config.system.name}-efi-vars.fd}")
         # VM needs writable EFI vars
         if ! test -e "$NIX_EFI_VARS"; then
-        ${if cfg.useBootLoader && cfg.useDefaultFilesystems then
+        ${if cfg.efi.keepVariables then
             # We still need the EFI var from the make-disk-image derivation
             # because our "switch-to-configuration" process might
             # write into it and we want to keep this data.
@@ -905,6 +905,13 @@ in
             Defaults to OVMF.
           '';
       };
+
+      keepVariables = mkOption {
+        type = types.bool;
+        default = cfg.useBootLoader;
+        defaultText = literalExpression "cfg.useBootLoader";
+        description = "Whether to keep EFI variable values from the generated system image";
+      };
     };
 
     virtualisation.tpm = {
diff --git a/nixos/tests/installer.nix b/nixos/tests/installer.nix
index 965e8a1ef5b8..7e835041eb39 100644
--- a/nixos/tests/installer.nix
+++ b/nixos/tests/installer.nix
@@ -513,6 +513,7 @@ let
           virtualisation.useBootLoader = true;
           virtualisation.useEFIBoot = isEfi;
           virtualisation.useDefaultFilesystems = false;
+          virtualisation.efi.keepVariables = false;
 
           virtualisation.fileSystems."/" = {
             device = "/dev/disk/by-label/this-is-not-real-and-will-never-be-used";
