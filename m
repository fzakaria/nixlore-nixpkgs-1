From: "Dalton Hubble" <dghubble@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Allow setting a name for Azure VHD images
Date: Sat, 22 Jun 2024 18:12:49 +0000
Message-ID: <321813.patch.6ad7e1563fd0@nixpkgs.nixlore.dev>
In-Reply-To: <321813@nixpkgs.nixlore.dev>
References: <321813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321813/commits/6ad7e1563fd0d763fb515fa42f0370e0d1475972
X-GitHub-Login: dghubble
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* Add an `azureImage.name` option to `azure-image.nix` to allow the
name to be set and set a reasonable default
* Motive:
  * `amazon-image.nix` provides a similar option `amazonImage.name`
  to set the filename for a generated VHD image.
  * Follow the default style of AWS and GCP images which include
  the nixos label and platform. Azure images were previously
  hardcoded to `disk.vhd` means subsequent tools must find out
  this info

Example:

```
ls ./result
nix-support nixos-azure-image-24.05.20240615.752c634-x86_64-linux.vhd`
```

```nix
  virtualisation = {
    azureImage = {
      name = "custom-name";
    };
  };
```
---
 nixos/modules/virtualisation/azure-image.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/virtualisation/azure-image.nix b/nixos/modules/virtualisation/azure-image.nix
index 98678346a8fd..040cb48fa16c 100644
--- a/nixos/modules/virtualisation/azure-image.nix
+++ b/nixos/modules/virtualisation/azure-image.nix
@@ -8,6 +8,11 @@ in
   imports = [ ./azure-common.nix ];
 
   options = {
+    virtualisation.azureImage.name = mkOption {
+      type = types.str;
+      description = "The name of the generated image file";
+      default = "nixos-azure-image-${config.system.nixos.label}-${pkgs.stdenv.hostPlatform.system}";
+    };
     virtualisation.azureImage.diskSize = mkOption {
       type = with types; either (enum [ "auto" ]) int;
       default = "auto";
@@ -28,7 +33,7 @@ in
     system.build.azureImage = import ../../lib/make-disk-image.nix {
       name = "azure-image";
       postVM = ''
-        ${pkgs.vmTools.qemu}/bin/qemu-img convert -f raw -o subformat=fixed,force_size -O vpc $diskImage $out/disk.vhd
+        ${pkgs.vmTools.qemu}/bin/qemu-img convert -f raw -o subformat=fixed,force_size -O vpc $diskImage $out/${cfg.name}.vhd
         rm $diskImage
       '';
       configFile = ./azure-config-user.nix;
