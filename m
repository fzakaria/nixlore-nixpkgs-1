From: "PRESFIL" <PRESFIL@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.r8168: 8.053.00 -> 8.055.00
Date: Sun, 29 Jun 2025 12:33:26 +0000
Message-ID: <361629.rc2173743140@nixpkgs.nixlore.dev>
In-Reply-To: <361629.rc2172866639@nixpkgs.nixlore.dev>
References: <361629@nixpkgs.nixlore.dev> <361629.rc2172866639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361629#discussion_r2173743140
X-GitHub-Login: PRESFIL
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/r8168/default.nix b/pkgs/os-specific/linux/r8168/default.nix
> @@ -13,18 +13,18 @@ in
> [...]
> +  version = "8.055.00";
>  
>    # This is a mirror. The original website[1] doesn't allow non-interactive
>    # downloads, instead emailing you a download link.
>    # [1] https://www.realtek.com/Download/List?cate_id=584
> -  # I've verified manually (`diff -r`) that the source code for version 8.053.00
> +  # I've verified manually (`diff -r`) that the source code for version 8.055.00
>    # is the same as the one available on the realtek website.

I applied this PR and the build completed successfully.

configuration
**configuration.nix:**
```nix
{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
  };
  outputs = inputs@{ self, nixpkgs, ... }:
    let
      system = "x86_64-linux";
      nixpkgsResult = import nixpkgs { inherit system; };
      patchedPackages' = nixpkgsResult.applyPatches {
        name = "nixpkgs-patched";
        src = nixpkgs;
        patches = [
          (nixpkgsResult.fetchpatch {
            url = "https://patch-diff.githubusercontent.com/raw/nixos/nixpkgs/pull/361629.patch";
            sha256 = "sha256-roddJiiLu07Vnq5o9nplKSEvnn3uSefKDQMt1FYWFqw=";
          })
        ];
      };
      pkgs = import patchedPackages' {
        inherit system;
        config = {
          allowUnfree = true;
        };
      };
    in {
    # NOTE: 'nixos' is the default hostname set by the installer
      nixosConfigurations.mortimer = nixpkgs.lib.nixosSystem {
        # NOTE: Change this to aarch64-linux if you are on ARM
        inherit pkgs;
        inherit system;
        modules = [ ./configuration.nix ];
      };
  };
}
```
**hardware-configuration.nix:**
```diff
modified   hardware-configuration.nix
@@ -11,8 +11,11 @@
   boot.initrd.availableKernelModules = [ "nvme" "xhci_pci" "ahci" "usb_storage" "usbhid" "sd_mod" ];
   boot.initrd.kernelModules = [ ];
   boot.kernelModules = [ "kvm-amd" ];
-  boot.extraModulePackages = [ ];
-
+  boot.blacklistedKernelModules =
+    [ "r8169" # for r8168
+    ];
+  boot.extraModulePackages = with config.boot.kernelPackages;
+    [ r8168 ];
   boot.supportedFilesystems = [ "ntfs" ];
 
   fileSystems."/" =
```
```sh
$ uname -r
6.12.33
```
