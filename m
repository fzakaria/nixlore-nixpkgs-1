From: "gesker" <gesker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Hyprland from nixpkgs-unstable on 24.05
Date: Thu, 26 Sep 2024 23:40:43 +0000
Message-ID: <344759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/344759
X-GitHub-Login: gesker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Seeing identical behavior to this issue reported by [@Vetoes ](https://github.com/Vetoes) over in the main Hyprland repository on https://github.com/hyprwm/Hyprland/issues/7773

However, the library indicated at the very beginning of the [core dump](https://github.com/user-attachments/files/16994652/coredump_2723.txt), [aquamarine package](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/by-name/aq/aquamarine/package.nix), does seem to be in included in the  [build/package.nix ](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/by-name/hy/hyprland/package.nix)file for Hyprland 43.0 here in the nixos-unstable branch.

Steps to reproduce the behavior:

1. Follow steps outlined in https://github.com/hyprwm/Hyprland/issues/7773

### Expected behavior

Bump version for Hyprland from 42.1 to 43.0 by referencing the nixos-unstable (`inputs.nixpkgs.follows`) in the flake and indicating prefixing `pkgs-unstable` to the package in the `programs.hyprland.package` attribute without issue.

### Screenshots

Core dump reported by @Vetoes is identical to the error received earlier today.

### Additional context

Same core dump if attempting to upgrade hyprland either via `nixos programs.hyprland` atrributes and/or via the `wayland.windowManager.hyprland` attributes made available by home-manager.

There does not appear to be an equivalent of the `aquamarine` in the [stable branch](https://search.nixos.org/packages?channel=24.05&from=0&size=50&sort=relevance&type=packages&query=aquamarine) search website as of the time of opening this issue. Adding the `aquamarine` package from nixos-unstable  to `home.packages = []` list did not appear to resolve the issue when attempting to bump the Hyprland version via home-manager.


### Notify maintainers

Mentioning @vaxry as appears active in this section of the nixpkgs repository. Also, just taking this as an opportunity to express gratitude for the Hyprland project. It is a significant value add and the efforts of those working on that project are very much appreciated. Thank you!

### Metadata
 `nix-shell -p nix-info --run "nix-info -m"` from PC/notebook is:

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.52, NixOS, 24.05 (Uakari), 24.05.20240926.8f7b5c9`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.7`
 - channels(root): `"nixos-24.05"`
 - nixpkgs: `/nix/store/2b208dddqm6p3dmjprmfb651rn1rj8ap-source`
```

relatively confident that gpu config is (mostly) correct as have been using Hyprland 42.1 for a number of months. Still, a copy of the gpu config pasted in below just in case it could be useful for this item. Some of the packages in my gpu.nix config may be superfluous from experimenting with that config file earlier this year but so far haven't gotten in the way.

```{ config, pkgs, ... }:

let
  optGpu-intel-bus-id = "PCI:1:0:0";
  optGpu-nvidia-bus-id = "PCI:0:2:0";
in
{
  nixpkgs.config.packageOverrides = pkgs: {
    intel-vaapi-driver = pkgs.intel-vaapi-driver.override { enableHybridCodec = true; };
    vaapiIntel = pkgs.vaapiIntel.override { enableHybridCodec = true; };
  };
  environment.systemPackages = with pkgs; [
    nvidia-docker
    nvidia-system-monitor-qt
    nvidia-vaapi-driver
    nvtopPackages.full
    egl-wayland
    intel-media-driver # LIBVA_DRIVER_NAME=iHD
    intel-vaapi-driver # LIBVA_DRIVER_NAME=i965
    libGL
    libglvnd
    libva-utils
    libvdpau-va-gl
    mesa
    vaapiIntel
    vaapiVdpau
    vdpauinfo
    vulkan-tools
    vulkan-validation-layers
    wgpu-utils
  ];

  hardware.opengl = {
    enable = true;
    driSupport = true;
    driSupport32Bit = true;
  };

  boot = {
    extraModulePackages = [
      config.boot.kernelPackages.nvidia_x11 # Match nvidia driver package below
    ];
    blacklistedKernelModules = [
      "skx_edac" # Nvidia EDAC memory - error on this machine
    ];
    kernelModules = [ "nvidia" ];
    kernelParams = [
      "nvidia.NVreg_PreserveVideoMemoryAllocations=1"
      "nvidia-drm.fbdev=1"
      "nvidia-drm.modeset=1"
    ];
    initrd.availableKernelModules = [
      "nvidia_modeset"
      "nvidia_uvm"
      "nvidia_drm"
    ];
  };

  services.xserver.videoDrivers = [ "nvidia" ];
  hardware.nvidia = {
    open = false;
    package = config.boot.kernelPackages.nvidia_x11;
    modesetting.enable = true; # Needed for DKMS
    nvidiaSettings = true; # Nvidia Settings GUI
    forceFullCompositionPipeline = false;
    nvidiaPersistenced = false;
    powerManagement.enable = true;
    powerManagement.finegrained = false;
    datacenter.enable = false; # default value is 'false'
    dynamicBoost.enable = false; # default value is 'false'
    prime = {
      sync.enable = false;
      offload = {
        enable = true;
        enableOffloadCmd = true;
      };
      intelBusId = "${optGpu-intel-bus-id}";
      nvidiaBusId = "${optGpu-nvidia-bus-id}";
    };
  };
}
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/344759
