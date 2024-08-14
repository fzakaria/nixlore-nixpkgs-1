From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coolercontrol.*: 1.3.0 -> 1.4.0
Date: Wed, 14 Aug 2024 21:30:45 +0000
Message-ID: <330480.c2289940358@nixpkgs.nixlore.dev>
In-Reply-To: <330480@nixpkgs.nixlore.dev>
References: <330480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330480#issuecomment-2289940358
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, this slipped off my radar.

> I'm unsure of what `@driverLink@` is exactly doing, but maybe you have an idea.

https://github.com/NixOS/nixpkgs/blob/35f02c744af354ff202ad829c803527b365d0ee5/pkgs/development/python-modules/nvidia-ml-py/default.nix#L20-L25

https://github.com/NixOS/nixpkgs/blob/da4ddb3be94a3b328f146d90462d2fbbfd543ca3/pkgs/build-support/add-driver-runpath/default.nix#L6-L8

```
↪ tree -la /run/opengl-driver/ -L 2
/run/opengl-driver/
├── lib -> /nix/store/g4gar0lac83yl5qnj51mhhcrnscl8lzk-mesa-24.0.7-drivers/lib
│   ├── d3d
│   ├── dri
│   ├── libEGL_mesa.so -> libEGL_mesa.so.0
│   ├── libEGL_mesa.so.0 -> libEGL_mesa.so.0.0.0
│   ├── libEGL_mesa.so.0.0.0
│   ├── libGLX_mesa.so -> libGLX_mesa.so.0
│   ├── libGLX_mesa.so.0 -> libGLX_mesa.so.0.0.0
│   ├── libGLX_mesa.so.0.0.0
│   ├── libVkLayer_INTEL_nullhw.so
│   ├── libVkLayer_MESA_device_select.so
│   ├── libVkLayer_MESA_overlay.so
│   ├── libvulkan_dzn.so
│   ├── libvulkan_intel_hasvk.so
│   ├── libvulkan_intel.so
│   ├── libvulkan_lvp.so
│   ├── libvulkan_nouveau.so
│   ├── libvulkan_radeon.so
│   ├── libvulkan_virtio.so
│   ├── libxatracker.so -> libxatracker.so.2
│   ├── libxatracker.so.2 -> libxatracker.so.2.5.0
│   ├── libxatracker.so.2.5.0
│   └── vdpau
└── share -> /nix/store/g4gar0lac83yl5qnj51mhhcrnscl8lzk-mesa-24.0.7-drivers/share
    ├── glvnd
    └── vulkan
```

Basically the prefix where the current booted system's GPU drivers are located.

I think for `libnvidia-ml.so` to be available, some CUDA setup magic in the derivation & the user's system is needed? Which I'm not at all familiar with.

> The Nvidia CLI utilities will still be used as a fallback.

Do you think it'd be fine to keep it as-is for now?
