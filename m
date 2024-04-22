From: "Garulf" <Garulf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Sunshine: cannot load libcuda.so.1
Date: Mon, 22 Apr 2024 01:05:01 +0000
Message-ID: <305688.c2068306941@nixpkgs.nixlore.dev>
In-Reply-To: <305688@nixpkgs.nixlore.dev>
References: <305688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/305688#issuecomment-2068306941
X-GitHub-Login: Garulf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think you have to enable it via an override:
> 
> ```
> environment.systemPackages = with pkgs; [
>   (unstable.sunshine.override { cudaSupport = true; })
> ];
> ```

Thank you for your reply. I tried but get the same (similar?) error:
```
[output_name] -- [5]
[2024:04:21:21:02:36]: Info: Sunshine version: 0.22.2
[2024:04:21:21:02:36]: Error: Couldn't initialize cuda: CUDA_ERROR_UNKNOWN:unknown error
[2024:04:21:21:02:36]: Error: Failed to gain CAP_SYS_ADMIN
[2024:04:21:21:02:36]: Info: /dev/dri/card0 -> nvidia-drm
[2024:04:21:21:02:36]: Info: System tray created
[2024:04:21:21:02:36]: Error: Environment variable WAYLAND_DISPLAY has not been defined
[2024:04:21:21:02:36]: Info: Detecting monitors
[2024:04:21:21:02:36]: Info: Detected monitor 0: DP-0, connected: true
[2024:04:21:21:02:36]: Info: Detected monitor 1: DP-1, connected: false
[2024:04:21:21:02:36]: Info: Detected monitor 2: HDMI-0, connected: true
[2024:04:21:21:02:36]: Info: Detected monitor 3: DP-2, connected: false
[2024:04:21:21:02:36]: Info: Detected monitor 4: DP-3, connected: false
[2024:04:21:21:02:36]: Info: Detected monitor 5: DP-4, connected: true
[2024:04:21:21:02:36]: Info: Detected monitor 6: DP-5, connected: false
[2024:04:21:21:02:36]: Info: Detected monitor 7: USB-C-0, connected: false
[2024:04:21:21:02:36]: Info: // Testing for available encoders, this may generate errors. You can safely ignore those errors. //
[2024:04:21:21:02:36]: Info: Trying encoder [nvenc]
[2024:04:21:21:02:36]: Info: Screencasting with X11
[2024:04:21:21:02:36]: Info: Configuring selected monitor (5) to stream
[2024:04:21:21:02:36]: Info: Streaming display: DP-4 with res 2560x1440 offset by 1440x560
[2024:04:21:21:02:36]: Error: Couldn't initialize cuda: CUDA_ERROR_UNKNOWN:unknown error
[2024:04:21:21:02:36]: Error: Couldn't initialize cuda: CUDA_ERROR_UNKNOWN:unknown error
[2024:04:21:21:02:36]: Info: Encoder [nvenc] failed
[2024:04:21:21:02:36]: Info: Trying encoder [vaapi]
[2024:04:21:21:02:36]: Info: Screencasting with X11
[2024:04:21:21:02:36]: Info: Configuring selected monitor (5) to stream
[2024:04:21:21:02:36]: Info: Streaming display: DP-4 with res 2560x1440 offset by 1440x560
[2024:04:21:21:02:36]: Info: SDR color coding [Rec. 601]
[2024:04:21:21:02:36]: Info: Color depth: 8-bit
[2024:04:21:21:02:36]: Info: Color range: [JPEG]
libva info: VA-API version 1.21.0
libva info: Trying to open /run/opengl-driver/lib/dri/nvidia_drv_video.so
libva info: Found init function __vaDriverInit_1_0
libva info: va_openDriver() returns 1
[2024:04:21:21:02:36]: Info: /run/opengl-driver/lib/dri/nvidia_drv_video.so init failed
[2024:04:21:21:02:36]: Error: Couldn't initialize va display: operation failed
[2024:04:21:21:02:36]: Info: SDR color coding [Rec. 601]
[2024:04:21:21:02:36]: Info: Color depth: 8-bit
[2024:04:21:21:02:36]: Info: Color range: [JPEG]
libva info: VA-API version 1.21.0
libva info: Trying to open /run/opengl-driver/lib/dri/nvidia_drv_video.so
libva info: Found init function __vaDriverInit_1_0
libva info: va_openDriver() returns 1
[2024:04:21:21:02:36]: Info: /run/opengl-driver/lib/dri/nvidia_drv_video.so init failed
[2024:04:21:21:02:36]: Error: Couldn't initialize va display: operation failed
[2024:04:21:21:02:36]: Info: SDR color coding [Rec. 601]
[2024:04:21:21:02:36]: Info: Color depth: 8-bit
[2024:04:21:21:02:36]: Info: Color range: [JPEG]
libva info: VA-API version 1.21.0
libva info: Trying to open /run/opengl-driver/lib/dri/nvidia_drv_video.so
libva info: Found init function __vaDriverInit_1_0
libva info: va_openDriver() returns 1
[2024:04:21:21:02:36]: Info: /run/opengl-driver/lib/dri/nvidia_drv_video.so init failed
[2024:04:21:21:02:36]: Error: Couldn't initialize va display: operation failed
[2024:04:21:21:02:36]: Info: SDR color coding [Rec. 601]
[2024:04:21:21:02:36]: Info: Color depth: 8-bit
[2024:04:21:21:02:36]: Info: Color range: [JPEG]
libva info: VA-API version 1.21.0
libva info: Trying to open /run/opengl-driver/lib/dri/nvidia_drv_video.so
libva info: Found init function __vaDriverInit_1_0
libva info: va_openDriver() returns 1
[2024:04:21:21:02:36]: Info: /run/opengl-driver/lib/dri/nvidia_drv_video.so init failed
[2024:04:21:21:02:36]: Error: Couldn't initialize va display: operation failed
[2024:04:21:21:02:36]: Info: Encoder [vaapi] failed
[2024:04:21:21:02:36]: Info: Trying encoder [software]
[2024:04:21:21:02:36]: Info: Screencasting with X11
[2024:04:21:21:02:36]: Info: Configuring selected monitor (5) to stream
[2024:04:21:21:02:36]: Info: Streaming display: DP-4 with res 2560x1440 offset by 1440x560
[2024:04:21:21:02:36]: Info: SDR color coding [Rec. 601]
[2024:04:21:21:02:36]: Info: Color depth: 8-bit
[2024:04:21:21:02:36]: Info: Color range: [JPEG]
[2024:04:21:21:02:36]: Info: [libx264 @ 0x38b7200] using cpu capabilities: MMX2 SSE2Fast SSSE3 SSE4.2 AVX FMA3 BMI2 AVX2
[2024:04:21:21:02:36]: Info: [libx264 @ 0x38b7200] profile High, level 4.2, 4:2:0, 8-bit
[2024:04:21:21:02:36]: Info: [libx264 @ 0x38b7200] frame I:1     Avg QP:31.00  size:  1203
[2024:04:21:21:02:36]: Info: [libx264 @ 0x38b7200] mb I  I16..4: 99.9%  0.0%  0.0%
[2024:04:21:21:02:36]: Info: [libx264 @ 0x38b7200] 8x8 transform intra:0.0%
[2024:04:21:21:02:36]: Info: [libx264 @ 0x38b7200] coded y,uvDC,uvAC intra: 0.0% 0.0% 0.0%
[2024:04:21:21:02:36]: Info: [libx264 @ 0x38b7200] i16 v,h,dc,p: 97%  0%  3%  0%
[2024:04:21:21:02:36]: Info: [libx264 @ 0x38b7200] i8 v,h,dc,ddl,ddr,vr,hd,vl,hu:  0%  0% 75% 12%  0%  0%  0%  0% 12%
[2024:04:21:21:02:36]: Info: [libx264 @ 0x38b7200] i4 v,h,dc,ddl,ddr,vr,hd,vl,hu:  0%  0% 100%  0%  0%  0%  0%  0%  0%
[2024:04:21:21:02:36]: Info: [libx264 @ 0x38b7200] i8c dc,h,v,p: 100%  0%  0%  0%
[2024:04:21:21:02:36]: Info: [libx264 @ 0x38b7200] kb/s:577.44
[2024:04:21:21:02:36]: Info: Screencasting with X11
[2024:04:21:21:02:36]: Info: Configuring selected monitor (5) to stream
[2024:04:21:21:02:36]: Info: Streaming display: DP-4 with res 2560x1440 offset by 1440x560
[2024:04:21:21:02:36]: Info:
[2024:04:21:21:02:36]: Info: // Ignore any errors mentioned above, they are not relevant. //
[2024:04:21:21:02:36]: Info:
[2024:04:21:21:02:36]: Info: Found H.264 encoder: libx264 [software]
[2024:04:21:21:02:36]: Info: Adding avahi service Sunshine
[2024:04:21:21:02:36]: Info: Configuration UI available at [https://localhost:47990]
[2024:04:21:21:02:37]: Info: Avahi service Sunshine successfully established.

```
