From: "IncredibleLaser" <IncredibleLaser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.udev.extraRules doesnt work with udev rules that use uaccess
Date: Fri, 05 Jun 2026 10:52:56 +0000
Message-ID: <308681.c4630722596@nixpkgs.nixlore.dev>
In-Reply-To: <308681@nixpkgs.nixlore.dev>
References: <308681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/308681#issuecomment-4630722596
X-GitHub-Login: IncredibleLaser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I recently ran into this problem and wrote a module for it, maybe it helps someone:

```nix
{
  config,
  lib,
  pkgs,
  ...
}:
let
  cfg = config.services.udev;
  inherit (lib) mapAttrsToList mkOption mkOptionDefault;
  inherit (lib.types)
    attrsOf
    lines
    path
    str
    submodule
    ;
  udevRules =
    { name, ... }:
    {
      options = {
        name = mkOption { type = str; };
        text = mkOption {
          type = lines;
          default = "";
        };
        destination = mkOption {
          type = path;
        };
      };
      config = {
        name = mkOptionDefault name;
        destination = mkOptionDefault "/etc/udev/rules.d/${name}.rules";
      };
    };
in
{
  options.services.udev.orderedRules = mkOption { type = attrsOf (submodule udevRules); };
  config.services.udev.packages = mapAttrsToList (
    _: value:
    (pkgs.writeTextFile {
      inherit (value) name text destination;
    })
  ) cfg.orderedRules;
}
```
It can then be used like so:
```nix
{
  services.udev.orderedRules."70-kiisu" = {
    text = ''
      #Flipper Zero serial port
      SUBSYSTEMS=="usb", ATTRS{idVendor}=="0483", ATTRS{idProduct}=="5740", ATTRS{manufacturer}=="Flipper Devices Inc.", TAG+="uaccess"
      #Flipper Zero DFU
      SUBSYSTEMS=="usb", ATTRS{idVendor}=="0483", ATTRS{idProduct}=="df11", ATTRS{manufacturer}=="STMicroelectronics", TAG+="uaccess"
      #Flipper ESP32s2 BlackMagic
      SUBSYSTEMS=="usb", ATTRS{idVendor}=="303a", ATTRS{idProduct}=="40??", ATTRS{manufacturer}=="Flipper Devices Inc.", TAG+="uaccess"
    '';
  };
}
```
