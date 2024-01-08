From: "nadir-ishiguro" <nadir-ishiguro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] btop: 1.2.13 -> 1.3.0
Date: Mon, 08 Jan 2024 17:21:06 +0000
Message-ID: <279502.c1881513514@nixpkgs.nixlore.dev>
In-Reply-To: <279502@nixpkgs.nixlore.dev>
References: <279502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279502#issuecomment-1881513514
X-GitHub-Login: nadir-ishiguro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It says in the [changelogs](https://github.com/aristocratos/btop/releases/tag/v1.3.0) that the newly added gpu support is not activated in the binaries they provide, but must be compiled in.

I'm just curious if this necessitates some config changes in the package. 

 In [the readme](https://github.com/aristocratos/btop#gpu-compatibility) it says the following:

> GPU compatibility
> 
> Btop++ supports NVIDIA and AMD GPUs out of the box on Linux x86_64, provided you have the correct drivers and libraries.
> 
> Compatibility with Intel GPUs using generic DRM calls is planned, as is compatibility for FreeBSD and macOS.
> 
> Gpu support will not work when static linking glibc (or musl, etc.)!
> 
> For x86_64 Linux the flag GPU_SUPPORT is automatically set to true, to manually disable gpu support set the flag to false, like:
> 
> make GPU_SUPPORT=false (or cmake -DBTOP_GPU=false with CMake)
> 
>     NVIDIA
> 
>     You must use an official NVIDIA driver, both the closed-source and [open-source](https://github.com/NVIDIA/open-gpu-kernel-modules) ones have been verified to work.
> 
>     In addition to that you must also have the nvidia-ml dynamic library installed, which should be included with the driver package of your distribution.
> 
>     AMD
> 
>     AMDGPU data is queried using the [ROCm SMI](https://github.com/RadeonOpenCompute/rocm_smi_lib) library, which may or may not be packaged for your distribution. If your distribution doesn't provide a package, btop++ is statically linked to ROCm SMI with the RSMI_STATIC=true make flag.
> 
>     This flag expects the ROCm SMI source code in lib/rocm_smi_lib, and compilation will fail if it's not there. The latest tested version is 5.6.x, which can be obtained with the following command:
> 
>    ` git clone https://github.com/RadeonOpenCompute/rocm_smi_lib.git --depth 1 -b rocm-5.6.x lib/rocm_smi_lib`
