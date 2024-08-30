From: "lafrenierejm" <lafrenierejm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Foldingathome ROCM GPU Support
Date: Fri, 30 Aug 2024 13:55:21 +0000
Message-ID: <304868.c2321341246@nixpkgs.nixlore.dev>
In-Reply-To: <304868@nixpkgs.nixlore.dev>
References: <304868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/304868#issuecomment-2321341246
X-GitHub-Login: lafrenierejm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> One workaround for that is to also set [programs.nix-ld.enable](https://search.nixos.org/options?channel=24.05&from=0&size=50&sort=relevance&type=packages&query=nix-ld), and then put the missing libraries in [programs.nix-ld.libraries](https://search.nixos.org/options?channel=24.05&from=0&size=50&sort=relevance&type=packages&query=nix-ld)

Thanks for the tip! Unfortunately, I haven't been able to get past the error even with these changes in place. I tried a couple combinations of packages based on my incredibly limited understanding of ROCm, then tried just shoving all of the potential packages into `nix-ld.libraries`. Here's my relevant config with the "just include every potential package" approach:

```nix
{
  pkgs,
  ...
}: {
  boot.initrd.kernelModules = ["amdgpu"];
  boot.kernelModules = ["kvm-amd"];

  environment.systemPackages = with pkgs; [
    radeontop
  ];

  hardware.opengl = {
    enable = true;
    driSupport = true;
    driSupport32Bit = true;
    extraPackages = with pkgs; [
      amdvlk
      clinfo
      libcxx
      rocmPackages.clr.icd
      rocmPackages.hipblas
      rocmPackages.rocblas
      rocmPackages.rocm-runtime
      rocmPackages.rocminfo
      stdenv.cc.cc
    ];
    extraPackages32 = with pkgs.driversi686Linux; [
      amdvlk
    ];
    setLdLibraryPath = true;
  };

  programs.nix-ld.enable = true;
  programs.nix-ld.libraries = with pkgs; [
    amdvlk
    clinfo
    libcxx
    rocmPackages.clr
    rocmPackages.clr.icd
    rocmPackages.hipblas
    rocmPackages.rocblas
    rocmPackages.rocm-runtime
    rocmPackages.rocminfo
    stdenv.cc.cc
  ];

  services.foldingathome.enable = true;

  # Heterogeneous-computing Interface for Portability (HIP)
  # https://rocm.docs.amd.com/projects/HIP/en/latest/index.html
  systemd.tmpfiles.rules = let
    rocmEnv = pkgs.symlinkJoin {
      name = "rocm-combined";
      paths = with pkgs.rocmPackages; [
        clr
        hipblas
        rocblas
        rocm-runtime
      ];
    };
  in [
    "L+ /opt/rcom - - - - ${rocmEnv}"
  ];
}
```
