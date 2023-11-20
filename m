From: "qitta" <qitta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: No /dev/spidev0.0 after enabling device tree overlay on raspberry pi 4
Date: Mon, 20 Nov 2023 13:21:51 +0000
Message-ID: <268713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/268713
X-GitHub-Login: qitta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi *,

I have issues enabling SPI on a raspberry pi 4 by applying the corresponding device tree overlay. The current approach seems to have no effect as there is no `/dev/spidev0.0` device after applying the configuration.

### Steps To Reproduce
Steps to reproduce the behavior:
1. build raspberry pi 4 image using `sd-image-aarch64-new-kernel-no-zfs-installer.nix` module
2. enable device tree overlay:

```nix
 boot = {
    kernelPackages = lib.mkForce pkgs.linuxPackages_latest;
    loader = {
      raspberryPi.version = 4;
      generic-extlinux-compatible.enable = lib.mkDefault true;
      grub.enable = lib.mkDefault false;
    };
  };

hardware.raspberry-pi."4".apply-overlays-dtmerge.enable = true;
  hardware.deviceTree = {
    enable = true;
    filter = "*rpi*.dtb";
    overlays = [
      { name = "spi0-0cs.dtbo"; dtboFile = "${pkgs.device-tree_rpi.overlays}/spi0-0cs.dtbo"; }
      { name = "ssd1306-spi.dtbo"; dtboFile = "${pkgs.device-tree_rpi.overlays}/ssd1306-spi.dtbo"; }

    ];
  };
  users.groups.spi = {};

  services.udev = {
    extraRules = ''
    KERNEL=="gpiochip0*", GROUP="wheel", MODE="0660"
    SUBSYSTEM=="spidev", KERNEL=="spidev0.0", GROUP="spi", MODE="0660"
    '';
  };
 

```
3. reboot

Expected behavior is to have a `/dev/spidev0.0` after reboot. The image is build with sd-image-aarch64-new-kernel-no-zfs-installer.nix from current nixos-unstable. Following the approach from the wiki or using rpi4 kernel didn't help either.

Am I doing something wrong or is this a bug?

Issue also mentioned on [nixos discourse](https://discourse.nixos.org/t/enabling-spi-on-raspberry-pi-4/35701)

Many thanks, qitta

---
GitHub: https://github.com/NixOS/nixpkgs/issues/268713
