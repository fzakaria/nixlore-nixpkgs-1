From: "diniamo" <diniamo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: OpenCL doesn't work with Nvidia
Date: Mon, 08 Jul 2024 21:57:59 +0000
Message-ID: <325378.c2215418324@nixpkgs.nixlore.dev>
In-Reply-To: <325378@nixpkgs.nixlore.dev>
References: <325378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/325378#issuecomment-2215418324
X-GitHub-Login: diniamo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```sh
❯ cat /run/opengl-driver/etc/OpenCL/vendors/nvidia.icd
/nix/store/fgh9qwggvjlwqdyyyx60zgx7hybww2py-nvidia-x11-555.58.02-6.6.36/lib/libnvidia-opencl.so.1
```

Setting the `__RM_ENABLE_VERBOSE_OUTPUT=1` doesn't change the output:
```
Number of platforms                               0

ICD loader properties
  ICD loader Name                                 OpenCL ICD Loader
  ICD loader Vendor                               OCL Icd free software
  ICD loader Version                              2.3.2
  ICD loader Profile                              OpenCL 3.0
```
Ahha, the last command's output includes this:
```
    145072:	/nix/store/fgh9qwggvjlwqdyyyx60zgx7hybww2py-nvidia-x11-555.58.02-6.6.36/lib/libnvidia-opencl.so.1: error: symbol lookup error: undefined symbol: clIcdGetPlatformIDsKHR (fatal)
```
