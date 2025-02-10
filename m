From: "cch000" <cch000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildLinux: allows overriding the default defconfig file
Date: Mon, 10 Feb 2025 16:12:51 +0000
Message-ID: <380281.c2648543015@nixpkgs.nixlore.dev>
In-Reply-To: <380281@nixpkgs.nixlore.dev>
References: <380281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380281#issuecomment-2648543015
X-GitHub-Login: cch000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Trying to test this by patching nixpkgs-unstable, but the config file that I provide seems to be ignored. I'm trying to build a localmodconfig.

Relevant files
# flake.nix
```nix
...
patched = (import nixpkgs {inherit system;}).applyPatches {
      name = "nixpkgs-kernel-patch";
      src = nixpkgs;
      patches = [
        (builtins.fetchurl {
          url = "https://patch-diff.githubusercontent.com/raw/NixOS/nixpkgs/pull/380281.patch";
          sha256 = "sha256:1j8miymf71a9y3r8jcpjb85yplazm0wbqkx8vpl73x3rxirc6c4s";
        })
      ];
    };
    pkgs = import patched {inherit system;};
...
```
# kernel.nix
``` nix
{
  pkgs,
  lib,
  ...
}: let
  baseKernel = pkgs.linuxKernel.kernels.linux_6_12;
  #suffix = "-athena";
  custom = baseKernel.override {
    inherit (baseKernel) src;
    inherit kernelPatches;

    ignoreConfigErrors = true;
    autoModules = false;
    enableCommonConfig = false;

    # generated using modprobed-db
    # make LSMOD=$HOME/.config/modprobed.db localmodconfig
    defconfigFile = ./config;
    structuredExtraConfig = with lib.kernel; {
      ASUS_ARMOURY = module;
      MZEN3 = yes;
    };
  };

  kernelPatches = let
    kversion = "6.12";
    cachy-patch = name: hash: {
      inherit name;
      patch = pkgs.fetchurl {
        inherit hash;
        url =
          "https://raw.githubusercontent.com"
          + "/CachyOS/kernel-patches/refs/heads/master"
          + "/${kversion}/${name}.patch";
      };
    };
  in [
    {
      name = "asus";
      patch = pkgs.fetchurl {
        url = "https://gitlab.com/asus-linux/fedora-kernel/-/raw/rog-6.12/asus-patch-series.patch?ref_type=heads";
        hash = "sha256-r2JJRbmyUqBaO0nVxTIgZFi7mYsNmvrkMNJYQ1PS6eA=";
      };
    }
    {
      name = "Native CPU optimizations";
      patch = pkgs.fetchurl {
        url =
          "https://raw.githubusercontent.com"
          + "/graysky2/kernel_compiler_patch"
          + "/master/lite-more-x86-64-ISA-levels-for-kernel-6.8-rc4+.patch";
        hash = "sha256-pgRWR/Aw8mhrLEIHVWmkDKmDP1WdzSzevQGxlk5ziM0=";
      };
    }

    (cachy-patch "0002-bbr3" "sha256-u3l1FRgHgQhxSUnI65X7C7NKZlMgmcu70T0gwX7awu4=")
    #(cachy-patch "0008-fixes" "sha256-PdWZdZpVwfDJ2EjMdXjs9cZCGg8s1Rn+cqvWcFP4AFA=")
    (cachy-patch "0006-perf-per-core" "sha256-b3wJDcLSLnwk4Kjp8+QV4gYX4vvjlQQZ9J6Pp58dz3w=")
    (cachy-patch "0008-zstd" "sha256-e/pnBzRG5Fse9AEms09IayfInFY9fph4uynGbPavgFc=")
  ];
in {
  #https://github.com/NixOS/nixpkgs/issues/154163
  nixpkgs.overlays = [
    (_final: super: {
      makeModulesClosure = x:
        super.makeModulesClosure (x // {allowMissing = true;});
    })
  ];

  boot.kernelPackages = pkgs.linuxPackagesFor custom;
}
```
