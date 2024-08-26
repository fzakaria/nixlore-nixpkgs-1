From: "lafrenierejm" <lafrenierejm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Foldingathome ROCM GPU Support
Date: Mon, 26 Aug 2024 01:03:02 +0000
Message-ID: <304868.c2309104169@nixpkgs.nixlore.dev>
In-Reply-To: <304868@nixpkgs.nixlore.dev>
References: <304868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/304868#issuecomment-2309104169
X-GitHub-Login: lafrenierejm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am encountering the same error as codebam.

> Could you please try playing with `extraPkgs` argument of the folding at home nix package (defined at https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/science/misc/foldingathome/client.nix#L13C3-L13C12) to see whether explicitly adding `libstdc++` in there solves the problem? If yes then it could be added to FHS packages. Sadly I don't have AMD-capable OpenCL so cannot test the suggestion myself.

I have been unable to get this to work. I tried just adding to the package's `extraPkgs`. I also tried explicitly adding the library directly to each of the following inputs in `pkgs/applications/science/misc/foldingathome/client.nix`:
1. fah-client's `nativeBuildInputs`
2. fah-client's `runtimeInputs`
3. fah-client's `buildInputs`
4. main package's `targetPkgs`

Regardless of whether I used plain `libcxx` or `rocmPackages.llvm.libcxx`, I still got the original error:
> opencl-device was set but OpenCL platform could not be found.
> ERROR:126: Neither CUDA nor OpenCL is available.

In case it helps, here are the relevant parts of my NixOS config:

```nix
{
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
      rocmPackages.clr.icd
      rocmPackages.rocminfo
      rocmPackages.rocm-runtime
    ];
    extraPackages32 = with pkgs.driversi686Linux; [
      amdvlk
    ];
    setLdLibraryPath = true;
  };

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
      ];
    };
  in [
    "L+ /opt/rcom - - - - ${rocmEnv}"
  ];
}
```
