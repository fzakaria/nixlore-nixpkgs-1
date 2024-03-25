From: "TimoVerbrugghe" <TimoVerbrugghe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oneVPL for intel gpus
Date: Mon, 25 Mar 2024 22:23:53 +0000
Message-ID: <264621.c2019025048@nixpkgs.nixlore.dev>
In-Reply-To: <264621@nixpkgs.nixlore.dev>
References: <264621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264621#issuecomment-2019025048
X-GitHub-Login: TimoVerbrugghe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This probably depends on the use case, but for transcoding in Jellyfin, `intel-media-driver` was still required for me. Without it, ffmpeg errored out:
> 
> ```
> [AVHWDeviceContext @ 0x1ca9ac0] Failed to initialise VAAPI connection: -1 (unknown libva error).
> Device creation failed: -5.
> Failed to set value 'vaapi=va:,kernel_driver=i915,driver=iHD' for option 'init_hw_device': Input/output error
> Error parsing global options: Input/output error
> ```
> 
> Additionally, since I wanted to enable regular tone mapping in Jellyfin (the VPP tone mapping was too dark for me), I had to add both `intel-compute-runtime` and `intel-ocl`. Only adding `intel-ocl` resulted in this error:
> 
> ```
> [AVHWDeviceContext @ 0x1678d00] Failed to get number of OpenCL platforms: -1001.
> Device creation failed: -19.
> Failed to set value 'opencl=ocl@va' for option 'init_hw_device': No such device
> Error parsing global options: No such device
> ```
> 
> This is the config I use while this PR is still [underway](https://nixpk.gs/pr-tracker.html?pr=264621). Mostly copied from [here](https://github.com/RyanGibb/nixos/blob/0dbb10a2e7deee8b76129c9f32c07ad7bfb555a5/hosts/elephant/default.nix#L73).
> 
> ```nix
> boot.kernelParams = [ "i915.enable_guc=3" ];
> 
> nixpkgs.config.packageOverrides = prev: {
>   ffmpeg_6 = prev.ffmpeg_6.overrideAttrs (old: rec {
>     configureFlags =
>       # Remove deprecated Intel Media SDK support
>       (builtins.filter (e: e != "--enable-libmfx") old.configureFlags)
>       # Add Intel VPL support
>       ++ [ "--enable-libvpl" ];
>     buildInputs = old.buildInputs ++ [
>       # VPL dispatcher
>       pkgs-unstable.libvpl
>     ];
>   });
> };
> 
> hardware.opengl = {
>   enable = true;
>   extraPackages = with pkgs; [
>     (pkgs.callPackage ../../pkgs/onevpl-intel-gpu.nix { })
>     intel-media-driver
>     intel-compute-runtime
>     intel-ocl
>   ];
> };
> ```

@programotuojes: it's interesting that you say that you had to both add intel-ocl and intel-compute-runtime as opengl extra packages. I tried this as well because I'm trying to run jellyfin opencl tone mapping as well (however inside of a docker container, not as a nixos service defined in configuration.nix). Added your PR, intel-ocl and intel-compute-runtime but jellyfin tone mapping still failing for me with the same error.

Additionally, if I do clinfo on the nixos machine, it seems to detect openCL for the CPU, but not on the GPU (instead of f.e. on my N5105 machine where it detects 2 opencl platforms, 1 CPU and GPU).

When you do clinfo, your machine with the PR applied shows 2 opencl platforms?

N100 clinfo output:

```
[nix-shell:/home/odd]# clinfo
Number of platforms                               1
  Platform Name                                   Intel(R) OpenCL
  Platform Vendor                                 Intel(R) Corporation
  Platform Version                                OpenCL 1.2 LINUX
  Platform Profile                                FULL_PROFILE
  Platform Extensions                             cl_khr_icd cl_khr_global_int32_base_atomics cl_khr_global_int32_extended_atomics cl_khr_local_int32_base_atomics cl_khr_local_int32_extended_atomics cl_khr_byte_addressable_store cl_khr_depth_images cl_khr_3d_image_writes cl_intel_exec_by_local_thread cl_khr_spir cl_khr_fp64
  Platform Extensions function suffix             INTEL

  Platform Name                                   Intel(R) OpenCL
Number of devices                                 1
  Device Name                                     Intel(R) N100
  Device Vendor                                   Intel(R) Corporation
  Device Vendor ID                                0x8086
  Device Version                                  OpenCL 1.2 (Build 475)
  Driver Version                                  1.2.0.475
  Device OpenCL C Version                         OpenCL C 1.2
  Device Type                                     CPU
  Device Profile                                  FULL_PROFILE
  Device Available                                Yes
  Compiler Available                              Yes
  Linker Available                                Yes
  Max compute units                               4
  Max clock frequency                             0MHz
  Device Partition                                (core)
    Max number of sub-devices                     4
    Supported partition types                     by counts, equally, by names (Intel)
    Supported affinity domains                    (n/a)
  Max work item dimensions                        3
  Max work item sizes                             8192x8192x8192
  Max work group size                             8192
  Preferred work group size multiple (kernel)     128
  Preferred / native vector sizes
    char                                                 1 / 32
    short                                                1 / 16
    int                                                  1 / 8
    long                                                 1 / 4
    half                                                 0 / 0        (n/a)
    float                                                1 / 8
    double                                               1 / 4        (cl_khr_fp64)
  Half-precision Floating-point support           (n/a)
  Single-precision Floating-point support         (core)
    Denormals                                     Yes
    Infinity and NANs                             Yes
    Round to nearest                              Yes
    Round to zero                                 No
    Round to infinity                             No
    IEEE754-2008 fused multiply-add               No
    Support is emulated in software               No
    Correctly-rounded divide and sqrt operations  No
  Double-precision Floating-point support         (cl_khr_fp64)
    Denormals                                     Yes
    Infinity and NANs                             Yes
    Round to nearest                              Yes
    Round to zero                                 Yes
    Round to infinity                             Yes
    IEEE754-2008 fused multiply-add               Yes
    Support is emulated in software               No
  Address bits                                    64, Little-Endian
  Global memory size                              12512915456 (11.65GiB)
  Error Correction support                        No
  Max memory allocation                           3128228864 (2.913GiB)
  Unified memory for Host and Device              Yes
  Minimum alignment for any data type             128 bytes
  Alignment of base address                       1024 bits (128 bytes)
  Global Memory cache type                        Read/Write
  Global Memory cache size                        524288 (512KiB)
  Global Memory cache line size                   64 bytes
  Image support                                   Yes
    Max number of samplers per kernel             480
    Max size for 1D images from buffer            195514304 pixels
    Max 1D or 2D image array size                 2048 images
    Max 2D image size                             16384x16384 pixels
    Max 3D image size                             2048x2048x2048 pixels
    Max number of read image args                 480
    Max number of write image args                480
  Local memory type                               Global
  Local memory size                               32768 (32KiB)
  Max number of constant args                     480
  Max constant buffer size                        131072 (128KiB)
  Max size of kernel argument                     3840 (3.75KiB)
  Queue properties
    Out-of-order execution                        Yes
    Profiling                                     Yes
    Local thread execution (Intel)                Yes
  Prefer user sync for interop                    No
  Profiling timer resolution                      1ns
  Execution capabilities
    Run OpenCL kernels                            Yes
    Run native kernels                            Yes
    SPIR versions                                 1.2
  printf() buffer size                            1048576 (1024KiB)
  Built-in kernels                                (n/a)
  Device Extensions                               cl_khr_icd cl_khr_global_int32_base_atomics cl_khr_global_int32_extended_atomics cl_khr_local_int32_base_atomics cl_khr_local_int32_extended_atomics cl_khr_byte_addressable_store cl_khr_depth_images cl_khr_3d_image_writes cl_intel_exec_by_local_thread cl_khr_spir cl_khr_fp64

NULL platform behavior
  clGetPlatformInfo(NULL, CL_PLATFORM_NAME, ...)  Intel(R) OpenCL
  clGetDeviceIDs(NULL, CL_DEVICE_TYPE_ALL, ...)   Success [INTEL]
  clCreateContext(NULL, ...) [default]            Success [INTEL]
  clCreateContextFromType(NULL, CL_DEVICE_TYPE_DEFAULT)  Success (1)
    Platform Name                                 Intel(R) OpenCL
    Device Name                                   Intel(R) N100
  clCreateContextFromType(NULL, CL_DEVICE_TYPE_CPU)  Success (1)
    Platform Name                                 Intel(R) OpenCL
    Device Name                                   Intel(R) N100
  clCreateContextFromType(NULL, CL_DEVICE_TYPE_GPU)  No devices found in platform
  clCreateContextFromType(NULL, CL_DEVICE_TYPE_ACCELERATOR)  No devices found in platform
  clCreateContextFromType(NULL, CL_DEVICE_TYPE_CUSTOM)  No devices found in platform
  clCreateContextFromType(NULL, CL_DEVICE_TYPE_ALL)  Success (1)
    Platform Name                                 Intel(R) OpenCL
    Device Name                                   Intel(R) N100

ICD loader properties
  ICD loader Name                                 OpenCL ICD Loader
  ICD loader Vendor                               OCL Icd free software
  ICD loader Version                              2.3.2
  ICD loader Profile                              OpenCL 3.0
```
