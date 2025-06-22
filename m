From: "andrewgigena" <andrewgigena@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opencl-caps-viewer: init at 1.20
Date: Sun, 22 Jun 2025 04:12:17 +0000
Message-ID: <418314.c2993923266@nixpkgs.nixlore.dev>
In-Reply-To: <418314@nixpkgs.nixlore.dev>
References: <418314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418314#issuecomment-2993923266
X-GitHub-Login: andrewgigena
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> => QT_PLUGIN_PATH= ./results/opencl-caps-viewer-x86_64-linux/bin/OpenCLCapsViewer 
> QApplication: invalid style override 'kvantum' passed, ignoring it.
> 	Available styles: Windows, Fusion
> Application start
> Trying to load library from libOpenCL.so
> Found library in libOpenCL.so
> Got valid function pointer for clGetPlatformIDs
> Loading OpenCL function pointers
> "Could not get platform count!"
> ```
> 
> Doesn't work for me, and I have no idea...

Thanks for testing. If you're getting "Could not get platform count!", it means the OpenCL ICD loader (libOpenCL.so) was found, but it failed to detect any OpenCL platforms. Sadly the app doesnt explain it very well. If your system lacks a GPU OpenCL driver or you want a fallback option, consider installing pocl, a CPU-based OpenCL implementation. Alternatively, you can install and enable the new Mesa driver called RustiCL.

If you're on NixOS, you can enable OpenCL support (both GPU and CPU) by adding this to your configuration:
```nix
{ pkgs, ... }:

{
  # Define GPU-related environment variables
  environment.sessionVariables = {
    RUSTICL_ENABLE = "radeonsi"; # Replace with the appropriate value for your GPU (https://mesamatrix.net/#RusticlOpenCL)
  };

  hardware = {
    amdgpu.initrd.enable = true;
    graphics = {
      enable = true;
      extraPackages = with pkgs; [
        mesa.opencl 
        pocl 
      ];
    };
  };
  
  environment.systemPackages = with pkgs; [
    clinfo
  ];
} 
```

After applying the config, try running:
```bash
$ clinfo -l
Platform #0: rusticl
 +-- Device #0: AMD Radeon RX 580 2048SP (radeonsi, polaris10, ACO, DRM 3.63, 6.15.0)
 `-- Device #1: AMD Radeon Graphics (radeonsi, renoir, ACO, DRM 3.63, 6.15.0)
Platform #1: Portable Computing Language
 `-- Device #0: cpu-znver4-AMD Ryzen 7 5700G with Radeon Graphics
```

This should confirm that OpenCL platforms are now available, then you can try opencl-caps-viewer and get something like this:

```bash
shadows@kepler ~/D/nixpkgs (feature/opencl-caps-viewer)> OpenCLCapsViewer
Application start
Trying to load library from libOpenCL.so
Found library in libOpenCL.so
Got valid function pointer for clGetPlatformIDs
Loading OpenCL function pointers
Found 2 OpenCL platforms
Reading platform info value for "CL_PLATFORM_PROFILE"
Reading platform info value for "CL_PLATFORM_VERSION"
Reading platform info value for "CL_PLATFORM_NAME"
Reading platform info value for "CL_PLATFORM_VENDOR"
Reading platform extension list with versions (CL >=3.0) for platform 0x7faa0fcac010
Reading extension info values for platform 0x7faa0fcac010
Reading platform info value for "CL_PLATFORM_ICD_SUFFIX_KHR"
Reading platform info value for "CL_PLATFORM_HOST_TIMER_RESOLUTION"
Reading platform info value for "CL_PLATFORM_PROFILE"
Reading platform info value for "CL_PLATFORM_VERSION"
Reading platform info value for "CL_PLATFORM_NAME"
Reading platform info value for "CL_PLATFORM_VENDOR"
Reading platform extension list with versions (CL >=3.0) for platform 0x7faa03dc9008
Reading extension info values for platform 0x7faa03dc9008
Reading platform info value for "CL_PLATFORM_ICD_SUFFIX_KHR"
Reading platform info value for "CL_PLATFORM_HOST_TIMER_RESOLUTION"
Reading devices for platform id 0x7faa0fcac010
Found 2 OpenCL device(s) for the current OpenCL platform
Reading properties for device 0x2c6b6950
Reading OpenCL version for device 0x2c6b6950
Device identifier is "AMD Radeon RX 580 2048SP (radeonsi, polaris10, ACO, DRM 3.63, 6.15.0)"
...
```

![image](https://github.com/user-attachments/assets/97b53b17-e383-450b-8af4-242013d242a6)
