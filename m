From: "eqfae" <eqfae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mpv vaapi support
Date: Sat, 03 Aug 2024 07:30:51 +0000
Message-ID: <331756.c2266617323@nixpkgs.nixlore.dev>
In-Reply-To: <331756@nixpkgs.nixlore.dev>
References: <331756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/331756#issuecomment-2266617323
X-GitHub-Login: eqfae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Mpv vaapi support works fine for me. Did you install the drivers? See https://wiki.nixos.org/wiki/Accelerated_Video_Playback.
> 
> You can also use https://github.com/NixOS/nixos-hardware if you want to simplify your hardware config. The intel-based profiles will automatically install vaapi drivers.

```
trace: evaluation warning: The option `hardware.opengl.enable' defined in `/nix/store/r26x43qclvxcgsgbx9pc8gy0pw3bmhjc-source/opengl.nix' has been renamed to `hardware.graphics.enable'.
trace: evaluation warning: i18n.inputMethod.enabled will be removed in a future release. Please use .type, and .enable = true instead

```

```
[   0.427][v][vo/gpu-next] Loading hwdec drivers for format: 'vaapi'
[   0.427][v][vo/gpu-next] Loading hwdec driver 'vaapi'
[   0.427][v][vo/gpu-next/vaapi] libplacebo dmabuf interop requires support for PL_HANDLE_DMA_BUF import.
[   0.427][v][vo/gpu-next/vaapi] VAAPI hwdec only works with OpenGL or Vulkan backends.
[   0.427][v][vo/gpu-next] Loading failed.
[   0.427][v][vd] Could not create device.
[   0.427][v][vd] Looking at hwdec hevc-nvdec-copy...
[   0.427][e][ffmpeg] AVHWDeviceContext: Cannot load libcuda.so.1
[   0.427][e][ffmpeg] AVHWDeviceContext: Could not dynamically load CUDA
[   0.427][v][vd] Could not create device.
[   0.427][v][vd] Looking at hwdec hevc-vaapi-copy...
[   0.427][v][vaapi] libva: VA-API version 1.22.0
[   0.427][v][vaapi] libva: Trying to open /run/opengl-driver/lib/dri/radeonsi_drv_video.so
[   0.430][v][vaapi] libva: Found init function __vaDriverInit_1_22
[   0.442][v][vaapi] libva: va_openDriver() returns 0
[   0.442][v][vaapi] Initialized VAAPI: version 1.22
[   0.442][d][ffmpeg] AVHWDeviceContext: VAAPI driver: Mesa Gallium driver 24.1.4 for AMD Radeon RX 580 Series (radeonsi, polaris10, LLVM 18.1.8, DRM 3.54, 6.6.43).
[   0.442][d][ffmpeg] AVHWDeviceContext: Driver not found in known nonstandard list, using standard behaviour.
[   0.442][v][vd] Trying hardware decoding via hevc-vaapi-copy.
[   0.446][v][vd] Selected codec: HEVC (High Efficiency Video Coding)


[   0.434][v][vo/gpu-next/cuda] Failed to load CUDA symbols
[   0.434][v][vo/gpu-next] Loading failed.
[   0.434][v][vd] Could not create device.
[   0.434][v][vd] Looking at hwdec hevc-vaapi...
[   0.434][v][vo/gpu-next] Loading hwdec drivers for format: 'vaapi'
[   0.434][v][vo/gpu-next] Loading hwdec driver 'vaapi'
[   0.434][v][vo/gpu-next/vaapi] libplacebo dmabuf interop requires support for PL_HANDLE_DMA_BUF import.
[   0.434][v][vo/gpu-next/vaapi] VAAPI hwdec only works with OpenGL or Vulkan backends.
[   0.434][v][vo/gpu-next] Loading failed.
[   0.434][v][vd] Could not create device.
[   0.434][v][vd] Looking at hwdec hevc-nvdec-copy...
[   0.434][e][ffmpeg] AVHWDeviceContext: Cannot load libcuda.so.1
[   0.434][e][ffmpeg] AVHWDeviceContext: Could not dynamically load CUDA
[   0.434][v][vd] Could not create device.
[   0.434][v][vd] Looking at hwdec hevc-vaapi-copy...
[   0.435][v][vaapi] libva: VA-API version 1.22.0
[   0.435][v][vaapi] libva: Trying to open /run/opengl-driver/lib/dri/radeonsi_drv_video.so
[   0.437][v][vaapi] libva: Found init function __vaDriverInit_1_22
[   0.450][v][vaapi] libva: va_openDriver() returns 0
[   0.450][v][vaapi] Initialized VAAPI: version 1.22
[   0.450][d][ffmpeg] AVHWDeviceContext: VAAPI driver: Mesa Gallium driver 24.1.4 for AMD Radeon RX 580 Series (radeonsi, polaris10, LLVM 18.1.8, DRM 3.54, 6.6.43).
[   0.450][d][ffmpeg] AVHWDeviceContext: Driver not found in known nonstandard list, using standard behaviour.
[   0.450][v][vd] Trying hardware decoding via hevc-vaapi-copy.
```
