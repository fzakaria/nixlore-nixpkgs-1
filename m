From: "ob7" <ob7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: lmstudio-cuda / lmstudio-rocm
Date: Wed, 23 Oct 2024 21:56:33 +0000
Message-ID: <340346.c2433539441@nixpkgs.nixlore.dev>
In-Reply-To: <340346@nixpkgs.nixlore.dev>
References: <340346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/340346#issuecomment-2433539441
X-GitHub-Login: ob7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It does detect nvidia cards, but it does not detect AMD.  Tested using Nvidia 3070 to confirm it detects Nvidia GPU.  Tested with AMD Vega Frontier to confirm it does not detect AMD gpu.

EDIT:  Retested using nixos-unstable, and got the AMD cards to work with lmstudio as well.
Config options used:
```
{ config, lib, pkgs, ... }:

{
  boot.initrd.kernelModules = [ "amdgpu" ];
  services.xserver.videoDrivers = [ "amdgpu" ];
  hardware.amdgpu.opencl.enable = true;
  nixpkgs.config.rocmSupport = true;
  environment.systemPackages = with pkgs; [
    rocmPackages.rocminfo
    clinfo
    rocmPackages.clr.icd
    nvtop-amd
  ];
}
```
