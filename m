From: "PhilT" <PhilT@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: hid-fanatecff
Date: Mon, 11 Dec 2023 20:58:30 +0000
Message-ID: <271117.c1850877643@nixpkgs.nixlore.dev>
In-Reply-To: <271117@nixpkgs.nixlore.dev>
References: <271117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271117#issuecomment-1850877643
X-GitHub-Login: PhilT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've never packaged anything in NixOS before (only been using it for a couple of months) but I managed to get a derivation working locally. Tested with `fftest` (`linuxConsoleTools`) and rFactor 2 (Needs a negative value for Steering effects strength (I used -60% or -6000 in `Controller.JSON`).

```
❯ cat src/hid-fanatecff/default.nix

{ lib
, stdenv
, fetchFromGitHub
, kernel
, kmod
, linuxConsoleTools
}:

let moduledir = "lib/modules/${kernel.version}/kernel/drivers/hid";
in
stdenv.mkDerivation rec {
  pname = "hid-fanatecff";
  version = "0.0.2";
  name = "hid-fanatecff-${version}-${kernel.version}";

  src = fetchFromGitHub {
    owner = "gotzl";
    repo = "hid-fanatecff";
    rev = "next";
    sha256 = "hHxh0VFHwLyAxUkXSpjc2VlXdyoABoenc2sAsewhLhs=";
  };

  hardeningDisable = [ "pic" "format" ];
  nativeBuildInputs = kernel.moduleBuildDependencies;

  patchPhase = ''
    mkdir -p $out/lib/udev/rules.d
    mkdir -p $out/${moduledir}
    substituteInPlace Makefile --replace "/etc/udev/rules.d" "$out/lib/udev/rules.d"
    substituteInPlace fanatec.rules --replace "/usr/bin/evdev-joystick" "${linuxConsoleTools}/bin/evdev-joystick" --replace "GROUP:=\"plugdev\"" "TAG+=\"uaccess\""
    sed -i '/depmod/d' Makefile
  '';

  makeFlags = [
    "KVERSION=${kernel.modDirVersion}"
    "KDIR=${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"
    "MODULEDIR=$(out)/${moduledir}"
  ];
}
```

```
❯ cat src/configuration.nix
{ config, pkgs, ... }:

let fanatecff = pkgs.linuxPackages.callPackage ./hid-fanatecff/default.nix {};
in
{
  boot.extraModulePackages = [ fanatecff ];
  services.udev.packages = [ fanatecff ];
  boot.kernelModules = [ "hid-fanatec" ];

  environment.systemPackages = with pkgs; [
  ];
}
```

Full repo is [here](https://github.com/PhilT/nixos-files) and that `configuration.nix` file is actually part of a bigger config [here](https://github.com/PhilT/nixos-files/blob/main/src/spruce/default.nix).

I will be taking a look into packaging it into nixpkgs when I get the chance.
