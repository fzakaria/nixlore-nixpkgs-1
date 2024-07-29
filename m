From: "bamhm182" <bamhm182@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Klipper flash script is broken
Date: Mon, 29 Jul 2024 02:00:42 +0000
Message-ID: <279552.c2254799576@nixpkgs.nixlore.dev>
In-Reply-To: <279552@nixpkgs.nixlore.dev>
References: <279552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/279552#issuecomment-2254799576
X-GitHub-Login: bamhm182
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been digging into flashing the MCU on my 3D printer all day, and while it's kind of trash, I got it to build and flash... The thing I don't understand is that the path that `services.klipper.firmwares.${mcu}` takes puts the location that klipper-firmware outputs (in `/nix/store`), and then klipper-flash attempts to use that as the `OUT` argument for `make`... `make` wants to write to the `OUT` directory, so you're going to have issues... I see that up above, it was fixed by bind mounting a rw directory over the path, but that's a little convoluted for "I just need my files in a rw location".

It also seems pretty redundant that we are building the firmware a second time, when klipper-firmware has already done that for us... I'm not familiar enough with building and flashing Klipper to see a different way to do it, though...

At any rate, I reworked the script a little bit and got it to work for my 3D printer with a BTT Manta M8P motherboard and I feel like it ought to work on others...


```
{ lib
, writeShellApplication
, gnumake
, pkgsCross
, klipper
, klipper-firmware
, python3
, avrdude
, stm32flash
, coreutils-full
, gcc-arm-embedded
, gcc
, libusb1
, dfu-util
, pkg-config
, flashMethodOverride ? null
, mcu ? "mcu"
, flashDevice ? "/dev/null"
, firmwareConfig ? ./simulator.cfg
}:
let
  supportedArches = [ "avr" "stm32" "lpc176x" ];
  matchBoard = with builtins; match ''^.*CONFIG_BOARD_DIRECTORY="([a-zA-Z0-9_]+)".*$'' (readFile firmwareConfig);
  boardArch = if matchBoard == null then null else builtins.head matchBoard;
  workingDir = "/tmp/flash.${mcu}/";
  flashMethod = (if flashMethodOverride == null then
    (if (boardArch == "stm32") then "serialflash" else "flash")
  else flashMethodOverride);
in
writeShellApplication {
  name = "klipper-flash-${mcu}";
  runtimeInputs = [
    python3
    pkgsCross.avr.stdenv.cc
    gnumake
    coreutils-full
    gcc-arm-embedded
    gcc
    libusb1
    dfu-util
    pkg-config
  ] ++ lib.optionals (boardArch == "avr") [ avrdude ] ++ lib.optionals (boardArch == "stm32") [ stm32flash ];
  text = if (builtins.elem boardArch supportedArches) then ''
    mkdir -p "${workingDir}"
    cp -r "${klipper-firmware}"/* "${workingDir}"
    make -C ${klipper.src} FLASH_DEVICE="${toString flashDevice}" OUT="${workingDir}" KCONFIG_CONFIG="${workingDir}config" ${flashMethod}
    rm -rf ${workingDir}
  '' else ''
    printf "Flashing Klipper firmware to your board is not supported yet.\n"
    printf "Please use the compiled firmware at ${klipper-firmware} and flash it using the tools provided for your microcontroller."
    exit 1
  '';
}
```

I want to see if I can figure out how to make things a little bit better before I go through trying to submit a PR, but I just wanted to post what I got working in the meantime...

Here's the file I'm using it in:

```
{ config, lib, pkgs, ... }:
let
  firmware = (pkgs.klipper-firmware.override {
    mcu = "mantam8pv2";
    firmwareConfig = ./mantam8pv2.cfg;
    gcc-arm-embedded = pkgs.gcc-arm-embedded-10;
  });
  flasher = (pkgs.callPackage ./klipper-flash.nix {
    flashMethodOverride = "flash";
    mcu = "mantam8pv2";
    klipper-firmware = firmware;
    firmwareConfig = ./mantam8pv2.cfg;
    flashDevice = "/dev/serial/by-id/usb-Klipper_stm32h723xx_0B0026001751313434373135-if00";
    gcc-arm-embedded = pkgs.gcc-arm-embedded-10;
  });
in
{
  config = lib.mkIf config.main.services.klipper.enable {
    environment.systemPackages = [
      firmware
      flasher
    ];
  };
}
```
