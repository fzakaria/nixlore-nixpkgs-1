From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `boot.loader.raspberrypi.firmwareConfig` got deprecated without providing alternatives
Date: Tue, 18 Jun 2024 13:10:45 +0000
Message-ID: <320557.c2176067772@nixpkgs.nixlore.dev>
In-Reply-To: <320557@nixpkgs.nixlore.dev>
References: <320557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/320557#issuecomment-2176067772
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It does seem what i wrote does work, but i had to split off spi1-cs3 and replace `bcrm,bcm2835` with `bcrm,bcm2711` for nix to pick it up. Im unsure why that is as it seems that `bcm2835` is the base?

I've now made a small module for myself that mimicks the dtoverlay parameter in config.txt by using ovmerge and sed which is probably horrible: 
```nix
{self, lib, config, pkgs, ...}: let
  inherit (builtins) map;
  inherit (lib) mkOption getExe;
  inherit (lib.types) listOf str;
  inherit (self.packages.${pkgs.system}) ovmerge;

  cfg = config.boot.raspi;
  kernelSrc = pkgs.fetchFromGitHub {
    owner = "raspberrypi";
    repo = "linux";
    rev = "cd92a9591833ea06d1f12391f6b027fcecf436a9";
    hash = "sha256-+9KpjeYFUeH0YCf40GICfTr/Tz++eNbUPenDOeKy+Vc=";
  };
in {
  options.boot.raspi.dtoverlays = mkOption {
    type = listOf str;
    default = [];
  };

  config = {
    hardware = {
      raspberry-pi."4".apply-overlays-dtmerge.enable = true;
      deviceTree = {
        enable = true;
        filter = "*rpi-4*.dtb";
        overlays = map (name: {
          inherit name;
          dtsFile = pkgs.runCommand "dtoverlay-${name}" {} ''
            cd ${kernelSrc}/arch/arm/boot/dts/overlays
            ${getExe ovmerge} ${name} | sed "s/brcm,bcm2835/brcm,bcm2711/g" > $out
          '';
        }) cfg.dtoverlays;
      };
    };
  };
}
```

So my original config.txt example now becomes: 
```nix
boot.raspi.dtoverlays = [
  "spi1-3cs-overlay.dts"
  "mcp251xfd-overlay.dts,spi0-0,interrupt=25"
  "mcp251xfd-overlay.dts,spi1-0,interrupt=24"
];
```
which i am personally quite happy with, but the hackiness of the sed and also ordering issues (if i e.g. define the spi1-3cs line in another module and it gets ordered after the others it breaks compilation) makes me reluctant of upstreaming an approach like this.
