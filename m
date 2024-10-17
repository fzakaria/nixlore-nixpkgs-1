From: "Keksgesicht" <Keksgesicht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] tuxedo-keyboard: fix compilation for kernel 6.10 and 6.11
Date: Thu, 17 Oct 2024 14:06:38 +0000
Message-ID: <336633.c2419653450@nixpkgs.nixlore.dev>
In-Reply-To: <336633@nixpkgs.nixlore.dev>
References: <336633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336633#issuecomment-2419653450
X-GitHub-Login: Keksgesicht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@chmanie disable the old `tuxedo-keyboard` option and copy the `pkgs/os-specific/linux/tuxedo-drivers/default.nix` file from this PR to local file.

Then try to something like that to your config:
```nix
{ config, ... }:

let
  cfgLinuxKernel  = config.boot.kernelPackages;
  tuxedo-pkg-file = pkgs/os-specific/linux/tuxedo-drivers/default.nix;
  tuxedo-drivers  = cfgLinuxKernel.callPackage tuxedo-pkg-file {};
in
{
  boot.kernelModules = [ "tuxedo_keyboard" ];
  boot.extraModulePackages = [ tuxedo-drivers ];
}
```

An alternative would be to clone your current nixpkgs commit and rebase the changes of this PR onto it. Then use this version of nixpkgs for your machine config. Just add the local path to your input.

Another thought that I had is to only use the package from the commit of this PR, but this **does not work** as the kernel minor version already changed over the time:
```nix
{ inputs, system, ... }:

let
  pkgs-master = import inputs.nixpkgs-master { # see a few messages above
    inherit system;
  };
  cfgLinuxKernel = pkgs-master.linuxKernel.packages.linux_6_11;
  tuxedo-drivers = cfgLinuxKernel.tuxedo-keyboard;
in
{
  boot.kernelModules = [ "tuxedo_keyboard" ];
  boot.extraModulePackages = [ tuxedo-drivers ];
}
```
