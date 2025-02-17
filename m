From: "ssoouurrggrraappeess" <ssoouurrggrraappeess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: prismlauncher: using software graphics instead of dedicated GPU
Date: Mon, 17 Feb 2025 23:18:33 +0000
Message-ID: <382971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/382971
X-GitHub-Login: ssoouurrggrraappeess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

25.05 (nixos-unstable)

### Describe the bug

First time using Prism Launcher on NixOS (or any Linux distro) after using it on Windows 10 for years, no issue. Loading into game, Minecraft uses software rendering (LLVM) instead of the dGPU (RX 7900 XT). I do not have this issue with any other game. I have ticked the option in Prism's performance settings (and tried it off, too) and it does not make a difference.

I am on NixOS 25.05 Warbler (nixos-unstable), with flakes and home-manager enabled. This is the only application I have that uses Java; all my other games are run through Steam and Heroic and work great. I am on GNOME using Wayland, with xwayland enabled. I have Hyprland installed, but I was not using Hyprland when using Prism Launcher & Minecraft.

I have reviewed a similar issue #296277 [https://github.com/NixOS/nixpkgs/issues/296277](url) but it didn't help in my situation.

Here are the potentially relevant lines of my configuration.nix:
```nix
{ config, lib, pkgs, inputs, ... }:

{
  imports =
    [ # Include the results of the hardware scan.
      ./hardware-configuration.nix
    ];

  # Spin up the amdgpu driver at launch.
  boot.initrd.kernelModules = ["amdgpu"];

  # Enable AMD GPU Hardware Acceleration
  hardware.graphics = {
    enable = true;
    enable32Bit = true;
    # extraPackages = [
    #   pkgs.amdvlk
    # ];
    # extraPackages32 = [
    #   pkgs.driversi686Linux.amdvlk
    # ];
  };

  # Enable the X11 windowing system.
  services.xserver.enable = true;

  # Enable AMD graphics drivers.
  services.xserver.videoDrivers = [ "amdgpu" ];

  # Enable the GNOME Desktop Environment.
  # services.xserver.displayManager.gdm.enable = true;
  services.xserver.desktopManager.gnome.enable = true;

  # Alternatively, enable the KDE Plasma Desktop Environment. (Please don't)
  # services.displayManager.sddm.enable = true;
  # services.displayManager.sddm.wayland.enable = true;
  # services.desktopManager.plasma6.enable = true;
  
  # Configures Cachix cache for hyprland
  nix.settings = {
    substituters = ["https://hyprland.cachix.org"];
    trusted-public-keys = ["hyprland.cachix.org-1:a7pgxzMz7+chwVL3/pzj6jIBMioiJM7ypFP8PwtkuGc="];
  };

  services.displayManager.sddm.enable = true;
  services.displayManager.sddm.wayland.enable = true;

  security.pam.services.hyprlock = {};

  programs.hyprland = {
    enable = true;
    package = inputs.hyprland.packages.${pkgs.stdenv.hostPlatform.system}.hyprland;
    portalPackage = inputs.hyprland.packages.${pkgs.stdenv.hostPlatform.system}.xdg-desktop-portal-hyprland;
    withUWSM = true;
    xwayland.enable = true;

  programs.java.enable = true; # Tried adding this out of desperation

  # Enable gamemode
  programs.gamemode.enable = true;
```

Any and all help is greatly appreciated :)

### Steps to reproduce

Add "prismlauncher" to configuration.nix
Launch Minecraft using Prism Launcher
Nervously scratch head

### Expected behaviour

Use dedicated GPU, much higher framerate

### Screenshots

![Image](https://github.com/user-attachments/assets/1aee2ae9-f9e1-4b5f-a9cf-1ba07a08dd9d)
![Image](https://github.com/user-attachments/assets/6a8bcdae-acb6-41ea-aaac-e678b16d21e9)
![Image](https://github.com/user-attachments/assets/d96dc3b0-5141-465a-a099-2eac6159d83f)

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.13, NixOS, 25.05 (Warbler), 25.05.20250216.d74a233`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - channels(root): `"nixos-24.11"`
 - nixpkgs: `/nix/store/s1fbk6a410xn8vcaj54iqv22agyn0ria-source`

### Notify maintainers


---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/382971
