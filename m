From: "C0D3-M4513R" <C0D3-M4513R@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Wierd flake behaviour
Date: Wed, 01 Nov 2023 17:44:58 +0000
Message-ID: <264854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/264854
X-GitHub-Login: C0D3-M4513R
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I'm using flakes to manage my nixos system, because I want to use Secure Boot (https://wiki.nixos.org/wiki/Secure_Boot).

Whilst trying to configure this I've ran into two curious things:
1.
```console
[user@nixos:~/nixos]$ nix flake check
warning: Git tree '/home/user/nixos' is dirty

[user@nixos:~/nixos]$ nix flake archive
warning: Git tree '/home/user/nixos' is dirty

[user@nixos:~/nixos]$ nix flake metadata
warning: Git tree '/home/user/nixos' is dirty
Resolved URL:  git+file:///home/user/nixos
Locked URL:    git+file:///home/user/nixos
Description:   System Nixos Flake
Path:          /nix/store/y6d3z368wj2n65mxjs92bgry7w054907-source
Last modified: 2023-11-01 16:31:56
Inputs:
├───lanzaboote: github:nix-community/lanzaboote/781303ad7ca3e41d38d18b6fd293163a61d4b319
│   ├───crane: github:ipetkov/crane/b7db46f0f1751f7b1d1911f6be7daf568ad5bc65
│   │   └───nixpkgs follows input 'lanzaboote/nixpkgs'
│   ├───flake-compat: github:edolstra/flake-compat/0f9255e01c2351cc7d116c072cb317785dd33b33
│   ├───flake-parts: github:hercules-ci/flake-parts/f76e870d64779109e41370848074ac4eaa1606ec
│   │   └───nixpkgs-lib follows input 'lanzaboote/nixpkgs'
│   ├───flake-utils: github:numtide/flake-utils/ff7b65b44d01cf9ba6a71320833626af21126384
│   │   └───systems: github:nix-systems/default/da67096a3b9bf56a91d16901293e51ba5b49a27e
│   ├───nixpkgs: github:NixOS/nixpkgs/4e43dd49630303b00120c11d00d4fb01bb40188d
│   ├───pre-commit-hooks-nix: github:cachix/pre-commit-hooks.nix/bd38df3d508dfcdff52cd243d297f218ed2257bf
│   │   ├───flake-compat follows input 'lanzaboote/flake-compat'
│   │   ├───flake-utils follows input 'lanzaboote/flake-utils'
│   │   ├───gitignore: github:hercules-ci/gitignore.nix/a20de23b925fd8264fd7fad6454652e142fd7f73
│   │   │   └───nixpkgs follows input 'lanzaboote/pre-commit-hooks-nix/nixpkgs'
│   │   ├───nixpkgs follows input 'lanzaboote/nixpkgs'
│   │   └───nixpkgs-stable: github:NixOS/nixpkgs/c37ca420157f4abc31e26f436c1145f8951ff373
│   └───rust-overlay: github:oxalica/rust-overlay/44210df7a70dcf0a81a5919f9422b6ae589ee673
│       ├───flake-utils follows input 'lanzaboote/flake-utils'
│       └───nixpkgs follows input 'lanzaboote/nixpkgs'
├───nixpkgs: github:NixOS/nixpkgs/017ef2132a5bda50bd713aeabce8f918502d4ec1
└───unstable: github:NixOS/nixpkgs/0cbe9f69c234a7700596e943bfae7ef27a31b735

[user@nixos:~/nixos]$ sudo nixos-rebuild switch --flake .#nixos-pc -vv
$ nix --extra-experimental-features nix-command flakes build --out-link /tmp/nixos-rebuild.DQN7Yf/nixos-rebuild .#nixosConfigurations."nixos-pc".config.system.build.nixos-rebuild -vv
evaluating derivation 'git+file:///home/user/nixos#nixosConfigurations."nixos-pc".config.system.build.nixos-rebuild'...
warning: Git tree '/home/user/nixos' is dirty
evaluating file '/nix/store/y6d3z368wj2n65mxjs92bgry7w054907-source/flake.nix'
$ exec /nix/store/lrif8ys9b2jkscg63lggyb3ym0lcnqr2-nixos-rebuild/bin/nixos-rebuild switch --flake .#nixos-pc -vv
building the system configuration...
Building in flake mode.
$ nix --extra-experimental-features nix-command flakes build .#nixosConfigurations."nixos-pc".config.system.build.toplevel -vv --out-link /tmp/nixos-rebuild.nM6qUk/result
evaluating derivation 'git+file:///home/user/nixos#nixosConfigurations."nixos-pc".config.system.build.toplevel'...
warning: Git tree '/home/user/nixos' is dirty
evaluating file '/nix/store/y6d3z368wj2n65mxjs92bgry7w054907-source/flake.nix'
$ sudo --preserve-env=NIXOS_INSTALL_BOOTLOADER -- nix-env -p /nix/var/nix/profiles/system --set /nix/store/16d3s9clgnsw21xbrfxd07yx0myyya78-nixos-system-nixos-23.05.20231030.017ef21
$ sudo --preserve-env=NIXOS_INSTALL_BOOTLOADER -- /nix/store/16d3s9clgnsw21xbrfxd07yx0myyya78-nixos-system-nixos-23.05.20231030.017ef21/bin/switch-to-configuration switch
Installing Lanzaboote to "/boot/efi"...
cp: cannot stat '/nix/store/90yqfnn4fl3h5kdzjmnqxf39562pwxch-source/secrets/initrd/keyfile0.bin': No such file or directory
Failed to install generation.: Failed to append initrd secrets with args `["/nix/store/6qm5p14l63d78p1p8dg3jv9s6f9z72xx-append-initrd-secrets/bin/append-initrd-secrets", "/tmp/.tmpZzbU6G/GEiJLDmONTZd4syl2UpFunDoARoFFd0s"]`
warning: error(s) occurred while switching to the new configuration
```
2.
```console
[user@nixos:~/nixosc]$ sudo nixos-rebuild switch --flake .#nixos-pc
[sudo] password for timon: 
warning: Git tree '/home/user/nixosc' is dirty
error: The option `description' does not exist. Definition values:
       - In `/nix/store/ivy331hh0ia94hn1fz5law1sazr1n7p5-source/flake.nix': "System Nixos Flake"
```
### Steps To Reproduce
Steps to reproduce the behavior:

idk honestly.

### Expected behavior
A clear and concise description of what you expected to happen.

The lanzaboote gets passed the correct paths.
And for the second one, that I can specify description and input.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.

~~I cannot change the current system configuration, because I lost it.~~
~~The configuration I'm trying to build right now is the replacement configuration for my system.~~
The configuration builds correctly with lanzaboote removed
I updated my system, so I have the configuration again.

here is my flake.nix (same for both scenarios. I just copied the entire directory to somewhere else)
flake.nix
```nix
{
  description = "System Nixos Flake";

  inputs = {
    # There are many ways to reference flake inputs.
    # The most widely used is `github:owner/name/reference`,
    # which represents the GitHub repository URL + branch/commit-id/tag.

    # Official NixOS package source, using nixos-unstable branch here
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-23.05";
    unstable.url = "github:NixOS/nixpkgs/nixos-unstable";
    lanzaboote.url = "github:nix-community/lanzaboote";
    # home-manager, used for managing user configuration
    #home-manager = {
    #  url = "github:nix-community/home-manager/release-23.05";
    #  # The `follows` keyword in inputs is used for inheritance.
    #  # Here, `inputs.nixpkgs` of home-manager is kept consistent with
    #  # the `inputs.nixpkgs` of the current flake,
    #  # to avoid problems caused by different versions of nixpkgs.
    #  inputs.nixpkgs.follows = "nixpkgs";
    #};
  };
  outputs = { self, nixpkgs, unstable, lanzaboote, ... }:
  let
    upkgs = { pkgs, ... }: {
          _module.args.upkgs = import unstable { 
            inherit (pkgs.stdenv.targetPlatform) system;
            config.allowUnfree = true; 
          };
    };
    in {

      nixosConfigurations = {
        "nixos-pc" = nixpkgs.lib.nixosSystem {
          system = "x86_64-linux";
          specialArgs.channels = { inherit nixpkgs unstable; };
          modules =  [
            upkgs
            ./hardware-configuration.nix
            ./configuration.nix
            ./fde.nix
            ./secure-boot.nix
            lanzaboote.nixosModules.lanzaboote
#            lenovo_ideapad_pro_5_16ach6/specific.nix
#            ./battery_power.nix
            ./localisazion.nix
            ./io.nix
            ./virtualization.nix
            ./gaming.nix
            ./amdgpu.nix
            ./netdata.nix
          ];
        };
      };
    };
}
```
and fde.nix for a little clarity of the paths for the keyfile0.bin and keyfile1.bin:
fde.nix
```nix
{ config, pkgs, ... }:

{
  # Bootloader.
  #boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;
  boot.loader.grub = {
    enable = true;
#    version = 2; #this is apparently ignored by nixos-rebuild.
    device = "nodev";
    efiSupport = true;
    enableCryptodisk = true;
  };
  boot.loader.efi.efiSysMountPoint = "/boot/efi";
  boot.initrd.secrets = {
    # Create /mnt/etc/secrets/initrd directory and copy keys to it
    "keyfile0.bin" = secrets/initrd/keyfile0.bin;
    "keyfile1.bin" = secrets/initrd/keyfile1.bin;
  };
  #the device uuid's should be set in hardware-config.nix.
  boot.initrd.luks.devices = {
      root = {
        #device = "/dev/disk/by-uuid/f1d7fec1-30f4-4a35-b9a8-8a5812adf3ff";
        preLVM = true;
        keyFile = "keyfile1.bin";
        allowDiscards = true;
      };
      boot = {
        #device = "/dev/disk/by-uuid/c3aa89ad-48c2-42a4-844b-5cc1e555f79c";
        preLVM = true;
        keyFile = "keyfile0.bin";
        allowDiscards = true;
      };
  };
  boot.initrd.availableKernelModules = [
    "aesni_intel"
    "cryptd"
  ];
}
```
secure-boot.nix
```nix
{lib,...}:
{
  boot = {
   loader.systemd-boot.enable = lib.mkForce false;
   loader.grub.enable = lib.mkForce false; 
   lanzaboote = {
      enable = true;
      pkiBundle = "/etc/secureboot";
    };
  };

}
```
### Notify maintainers

Idk what to put here tbh.

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.60, NixOS, 23.05 (Stoat), 23.05.20231029.3e10c80`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.6`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/264854
