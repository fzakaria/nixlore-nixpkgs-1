From: "tschai-yim" <tschai-yim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Recent update causes VLC to segfault
Date: Fri, 26 Jan 2024 09:49:45 +0000
Message-ID: <283083.c1911766298@nixpkgs.nixlore.dev>
In-Reply-To: <283083@nixpkgs.nixlore.dev>
References: <283083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/283083#issuecomment-1911766298
X-GitHub-Login: tschai-yim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also ran into this issue with the following settings (dGPU is `Quadro P2000` iGPU is `Intel® UHD Graphics 630 (CFL GT2)`):
```nix
hardware.opengl = {
  enable = true;
  driSupport = true;
  driSupport32Bit = true;
  # Extra packages taken from https://github.com/NixOS/nixos-hardware
  extraPackages = with pkgs; [
    (intel-vaapi-driver.override {
      enableHybridCodec = true;
    })
    libvdpau-va-gl
    intel-media-driver
    vaapiVdpau
  ];
};
services.xserver.videoDrivers = [ "nvidia" ];
hardware.nvidia = {
  # Enable to fix screen tearing
  modesetting.enable = true;
  # Prime is setup with offload
  prime.offload.enable = true;
};
```
MPV by default uses software decoding but you can use hardware decoding by passing  `--hwdec <api>`. There
-  `vaapi`: works
- `cuda`: works (with `nvidia-offload`)
- `vdpau`: doesn't work
- `nvdec`: doesn't work

With VLC I have the following results depending on the environment variables:

| `LIBVA_DRIVER_NAME`| `VDPAU_DRIVER`| `vaDriverInit` version | `va_openDriver()` return value | intermediate error | `VDPAU` implementation | Result |
| :--: | :--: | :-- |:-- |:-- |:-- |:-- |
| `iHD`| - | `__vaDriverInit_1_20` | `0` | - | `NVIDIA VDPAU` | seg fault |
| `i965`| - | `__vaDriverInit_1_20` |`0` | - | `NVIDIA VDPAU` | seg fault |
| `nvidia`| - / `nvidia` | `__vaDriverInit_1_0` | `0` | `glconv_vaapi_x11 gl error: vaDeriveImage: operation failed` | `NVIDIA VDPAU` | seg fault |
| `vdpau`| - / `nvidia` | `__vaDriverInit_1_20` | `0` | `glconv_vaapi_x11 gl error: vaCreateSurfaces: attribute not supported` | `NVIDIA VDPAU` | seg fault |
| `i965`| `va_gl` | `__vaDriverInit_1_20` | `0` |-| `OpenGL/VAAPI backend for VDPAU` | seg faults |
| `iHD` | `va_gl` | `__vaDriverInit_1_20` | `0` | -|`OpenGL/VAAPI backend for VDPAU` | seg faults |
| `vdpau` | `va_gl` | `__vaDriverInit_1_20` +30 times | 1x`-1` +30x`0`| `Maximum number of clients reached` and `vdpau_drv_video.so init failed` and `glconv_vaapi_x11 gl error: vaCreateSurfaces: attribute not supported` | `OpenGL/VAAPI backend for VDPAU` | no crash but no video (just black)|

Without `VDPAU_DRIVER` it always wants to use the dGPU. Interestingly `LIBVA_DRIVER_NAME=vdpau VDPAU_DRIVER=va_gl` doesn't crash but enters some kind of race condition which leads to `Maximum number of clients reached`. Also there are a bunch of x11 errors, while I am using wayland (GNOME). I've attached all logfiles below if somebody wants to look at them. ([output.log](https://github.com/NixOS/nixpkgs/files/14063104/output.log))

Lastly AVI videos in VLC do work with `i965` and `iHD` but from the logs it seems that hardware decoding fails and it just falls back to software.
