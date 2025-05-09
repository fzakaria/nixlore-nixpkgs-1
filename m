From: "minor1o" <minor1o@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: klipper
Date: Fri, 09 May 2025 17:42:46 +0000
Message-ID: <405661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/405661
X-GitHub-Login: minor1o
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce

```
{
  config,
  lib,
  pkgs,
  ...
}:
{
  environment.systemPackages = with pkgs; [
    usbutils # needed for lsusb to find out /dev/serial/by-id
    v4l-utils # needed for v4l2-ctl --device=/dev/video0 --all
    klipper # Klipper 3D printer firmware
    klipper-flash # klipper-flash-mcu
    klipper-genconf # klipper-genconf;
    klipper-firmware # Firmware part of Klipper
    klipper-estimator # Tool for determining the time a print will take using the Klipper firmware
    moonraker # API web server for Klipper
    fluidd # Klipper web interface
    
    gcc-arm-embedded # Convert klipper.elf to bin file
    bash # GNU Bourne-Again Shell, the de facto standard shell on Linux
    coreutils # GNU Core Utilities

    dfu-util # Device firmware update (DFU) USB programmer
    stm32flash # Open source flash program for the STM32
    openocd # Free and Open On-Chip Debugging, In-System Programming and Boundary-Scan Testing
  ];

  services = {
    udev.enable = true;
    klipper = {
      enable = true;
      user = "klipper";
      group = "klipper";
      mutableConfig = true;
      configFile = "${KLIPPER_CONFIG_PATH}/printer.cfg";
      configDir = KLIPPER_CONFIG_PATH;
      logFile = "/var/log/klipper/klippy.log";
      firmwares = {
        mcu = {
          enable = true;
          enableKlipperFlash = true; # so enable it to have klipper-flash-mcu
          configFile = "${firmwareConfigs}/stm32f407noboot.cfg";
          serial = "/dev/serial/by-id/usb-Klipper_stm32f407xx_2C0030000A50303448303120-if00";
        };
        eddy = {
          enable = true;
          configFile = "${firmwareConfigs}/rp2040_eddy.cfg";
          serial = "/dev/serial/by-id/usb-Klipper_rp2040_45474E621A84A8FA-if00";
        };
      };
    };
  };
}
```

### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

_No response_

### Relevant log output

```console
https://pastebin.com/TbSFtiQ6
```

### Additional context

_No response_

### System metadata

```
nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.26, NixOS, 25.05 (Warbler), 25.05.20250508.dda3dcd`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - channels(root): `"home-manager, nixos-24.11"`
 - nixpkgs: `/nix/store/1yvl4w6xbqz33m5xffwy8811lad2gqw4-source`
```


### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/405661
