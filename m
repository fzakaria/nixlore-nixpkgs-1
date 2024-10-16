From: "ReturnRei" <ReturnRei@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Crash when a program uses openCL with AMD
Date: Wed, 16 Oct 2024 20:20:11 +0000
Message-ID: <305108.c2417869783@nixpkgs.nixlore.dev>
In-Reply-To: <305108@nixpkgs.nixlore.dev>
References: <305108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/305108#issuecomment-2417869783
X-GitHub-Login: ReturnRei
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Similar issue here, version 6 resulted in segfault.
Version 5 "works" but anytime I run `clinfo` or `hashcat -I` I get screen flickering.

Gpu `AMD Radeon RX 570 Series`
```
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.56, NixOS, 24.05 (Uakari), 24.05.5709.c0b1da36f7c3`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.8`
 - channels(root): `"nixos-24.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
```
{ config, lib, pkgs, ... }:

{
  services.xserver.enable = true;
  services.xserver.videoDrivers = ["amdgpu"];
#  boot.initrd.kernelModules = ["amdgpu"];
  hardware.opengl = {

  enable = true;
  driSupport = true;
  driSupport32Bit = true;
  extraPackages = with pkgs; [ 
    amdvlk
    rocmPackages_5.clr.icd
    rocmPackages_5.clr
    rocmPackages_5.rocm-runtime
  ];
};
  systemd.tmpfiles.rules = [
    "L+    /opt/rocm/hip   -    -    -     -    ${pkgs.rocmPackages_5.clr}"
  ];

  environment.variables = {
  ROC_ENABLE_PRE_VEGA = "1";
};
environment.systemPackages = with pkgs; [ 
  lact
  amdgpu_top
  rocmPackages_5.rocminfo
  vulkan-tools

];
systemd.packages = with pkgs; [ lact ];
systemd.services.lactd.wantedBy = ["multi-user.target"];

}
```
EDIT:
This seems like a good enough quickfix if it might help someone.
RustiCL seems promising
```

{ config, lib, pkgs, ... }:

let
  pkgsUnstable = import <unstable> { config = config.nixpkgs.config; };
in
{
  services.xserver.enable = true;
  services.xserver.videoDrivers = [ "amdgpu" ];
  boot.initrd.kernelModules = [ "amdgpu" ];

  hardware.opengl = {
    enable = true;
    driSupport = true;
    driSupport32Bit = true;
    extraPackages = with pkgs; [
      mesa.opencl
    ];
  };

  environment.variables = {
    RUSTICL_ENABLE = "radeonsi";
  };

  environment.systemPackages = with pkgs; [
    lact
    amdgpu_top
    vulkan-tools
  ];

  systemd.packages = with pkgs; [ lact ];
  systemd.services.lactd.wantedBy = [ "multi-user.target" ];
}

```
