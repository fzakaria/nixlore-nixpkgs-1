From: "JackPala" <JackPala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: brave: no hardware acceleration for nvidia
Date: Fri, 25 Apr 2025 23:02:27 +0000
Message-ID: <401907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/401907
X-GitHub-Login: JackPala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

I get this error in brave://gpu

```
Graphics Feature Status
=======================
*   Canvas: Software only, hardware acceleration unavailable
*   Direct Rendering Display Compositor: Disabled
*   Compositing: Software only. Hardware acceleration disabled
*   Multiple Raster Threads: Enabled
*   OpenGL: Disabled
*   Rasterization: Software only. Hardware acceleration disabled
*   Raw Draw: Disabled
*   Skia Graphite: Disabled
*   Video Decode: Software only. Hardware acceleration disabled
*   Video Encode: Software only. Hardware acceleration disabled
*   Vulkan: Disabled
*   WebGL: Software only, hardware acceleration unavailable
*   WebGL2: Software only, hardware acceleration unavailable
*   WebGPU: Disabled
*   WebNN: Software only, hardware acceleration unavailable
```

### Steps to reproduce

Install brave, and install chromium, alongside working nvidia wayland graphics drivers. Chromium will have working hardware acceleration but brave will not

### Expected behaviour

Fully function hardware acceleration

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

My nvidia config that works everywhere else thusfar:

```
{ config, lib, pkgs, ...}:
{

# Enable OpenGL
hardware.graphics = {
        enable = true;
        enable32Bit = true;
        # Enable Support for VAAPI
        extraPackages = with pkgs; [
                nvidia-vaapi-driver
        ];
};


# Load nvidia driver for Xorg and Wayland
services.xserver.videoDrivers = ["nvidia"];

environment.systemPackages = with pkgs; [
        libva-utils
        vdpauinfo
        vulkan-tools
        vulkan-validation-layers
        libvdpau-va-gl
        egl-wayland
        wgpu-utils
        mesa
        libglvnd
        #nvtop
        #nvitop
        libGL
        vulkan-loader
        vulkan-validation-layers
];

# Enable Container support
hardware.nvidia-container-toolkit.enable = true;


hardware.nvidia = {

        # Modesetting is required
        modesetting.enable = true;

        # Uses closed source driver
        open = true;

        # Enable nvidia settings menu
        nvidiaSettings = true;

        # Select driver version
        package = config.boot.kernelPackages.nvidiaPackages.latest;

};

# Fix Hardware acceleration routing for browsers
environment.variables = {
    MOZ_DISABLE_RDD_SANDBOX = "1";
    LIBVA_DRIVER_NAME = "nvidia";
    GBM_BACKEND = "nvidia-drm";
    __GLX_VENDOR_LIBRARY_NAME = "nvidia";
    NVD_BACKEND = "direct";
    EGL_PLATFORM = "wayland";
    WLR_NO_HARDWARE_CURSORS = "1";
};

# Docker GPU Support
virtualisation.docker = {
        enableNvidia = true;
};



}

```

I have tried many various command line args for brave:

```
      --ozone-platform=wayland
      --enable-features=UseOzonePlatform
      --use-gl=egl
      --enable-gpu-rasterization
      --ignore-gpu-blocklist
      --enable-features=VaapiVideoDecoder,VaapiVideoEncoder,VaapiIgnoreDriverChecks
      --enable-features=CanvasOopRasterization,RawDraw,SkiaGraphite,WebGL,WebGL2,WebGPU,WebNN
       --enable-features=Vulkan,VulkanFromANGLE,DefaultANGLEVulkan


``` 
I have also tried many different variations of these command lines, such as Vulkan and no VAAPI, VAAPI and  no Vulkan, and no of either

### System metadata

```


nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.22, NixOS, 25.05 (Warbler), 25.05pre780821.c8cd81426f45`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.14`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`


```

### Notify maintainers

@uskudnik @rht @JeffLabonte @nasirhm @buckley310 @matteo-pacini

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/401907
