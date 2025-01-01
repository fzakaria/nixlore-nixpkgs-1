From: "tomsrobots" <tomsrobots@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: Minimal Plasma setup
Date: Wed, 01 Jan 2025 00:09:36 +0000
Message-ID: <369811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/369811
X-GitHub-Login: tomsrobots
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Minimal configuration.nix

```
{ config, pkgs, ... }:

{
  imports =
    [
      ./hardware-configuration.nix
    ];

  boot.loader = {
    systemd-boot.enable = true;
    efi.canTouchEfiVariables = true;
  };

  networking.hostName = "mycomputer"; # Define your hostname.

  # Set your time zone.
  time.timeZone = "America/Denver";

  networking.useDHCP = false;
  networking.interfaces.enp0s3.useDHCP = true;

  # Enable the X11 windowing system.
  services.xserver.enable = true;

  # Enable kde plasma desktop environment
  services.displayManager.sddm.enable = true;
  services.xserver.desktopManager.plasma5.enable = true;

  # Configure keymap in X11
  services.xserver.xkb.layout = "us";
  services.xserver.xkb.options = "eurosign:e";

  users.users.myuser = {
    isNormalUser = true;
    extraGroups = [ "wheel" ];
  };

   environment.systemPackages = with pkgs; [
     vim # Do not forget to add an editor to edit configuration.nix! The Nano editor is also installed by default.
     wget
     firefox
   ];

  system.stateVersion = "23.05";

}
```

## After nixos-rebuild switch --flake .#myuser
```
building the system configuration...
error: builder for '/nix/store/vn76130y5jglifxrifb2fz5kghxrza0d-system-path.drv' failed with exit code 1;
       last 2 log lines:
       > created 32791 symlinks in user environment
       > install-info: No such file or directory for gzip -d
       For full logs, run 'nix log /nix/store/vn76130y5jglifxrifb2fz5kghxrza0d-system-path.drv'.
error: 1 dependencies of derivation '/nix/store/dn1zd5hw65c4bir97bxpbx503fywilqc-nixos-system-mycomputer-25.05.20241229.88195a9.drv' failed to build
```

The full log only contains the error shown.

## Connected to other issue
There is another issue located at [[Build failure: x11-fonts gunzip: cannot execute: required file not found](https://github.com/NixOS/nixpkgs/issues/355634#top)](https://github.com/NixOS/nixpkgs/issues/355634). This looks to be the same issue, but appears on a minimal setup.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/369811
