From: "DoctorDalek1963" <DoctorDalek1963@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Foldingathome ROCM GPU Support
Date: Thu, 24 Jul 2025 23:03:04 +0000
Message-ID: <304868.c3115253378@nixpkgs.nixlore.dev>
In-Reply-To: <304868@nixpkgs.nixlore.dev>
References: <304868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/304868#issuecomment-3115253378
X-GitHub-Login: DoctorDalek1963
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can make this work with the following (taken from [here](https://blog.wjt.je/running-foldingathome-on-nixos-with-opencl-support-for-amd-gpu)), but only when I run `fah-client` directly. The systemd service seems to be broken but it's also broken on a different device with an Nvidia GPU, so I think that problem is unrelated.

```nix
hardware.amdgpu.opencl.enable = true;
systemd.tmpfiles.rules = ["L+ /opt/rocm/hip - - - - ${pkgs.rocmPackages.clr}"];
environment.variables.OCL_ICD_VENDORS = "${pkgs.rocmPackages.clr.icd}/etc/OpenCL/vendors/";
```

Could/should this be included in `hardware.amdgpu.opencl.enable`?
