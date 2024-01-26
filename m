From: "ZetaArashi" <ZetaArashi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Recent update causes VLC to segfault
Date: Fri, 26 Jan 2024 00:58:25 +0000
Message-ID: <283083.c1911242931@nixpkgs.nixlore.dev>
In-Reply-To: <283083@nixpkgs.nixlore.dev>
References: <283083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/283083#issuecomment-1911242931
X-GitHub-Login: ZetaArashi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tacking on in here that I'm also having this issue, with a simpler configuration. Also, VLC does not segfault with all video formats. I've tested AVI (works), MP4 (segfault), MKV (segfault), and WEBM (works). Examples of each:

Failure
```
[zeta@nixos ~]$ vlc All\ to\ Myself.mp4 
VLC media player 3.0.20 Vetinari (revision 3.0.20-0-g6f0d0ab126b)
[000000000079b520] main libvlc: Running vlc with the default interface. Use 'cvlc' to use vlc without interface.
[00007f143c004b70] gl gl: Initialized libplacebo v5.264.1 (API v264)
libva info: VA-API version 1.20.0
libva info: User environment variable requested driver 'nvidia'
libva info: Trying to open /run/opengl-driver/lib/dri/nvidia_drv_video.so
libva info: Found init function __vaDriverInit_1_0
libva info: va_openDriver() returns 0
[00007f143c004b70] glconv_vaapi_x11 gl error: vaDeriveImage: operation failed
[00007f1440044fe0] main video output error: video output creation failed
[00007f144cc094f0] main decoder error: failed to create video output
[00007f143c03e510] gl gl: Initialized libplacebo v5.264.1 (API v264)
[00007f144cc094f0] avcodec decoder: Using NVIDIA VDPAU Driver Shared Library  545.29.06  Thu Nov 16 01:46:47 UTC 2023 for hardware decoding
Segmentation fault (core dumped)
```

Success
```
[zeta@nixos ~]$ vlc Following\ the\ Feeling.webm 
VLC media player 3.0.20 Vetinari (revision 3.0.20-0-g6f0d0ab126b)
[0000000000cb6520] main libvlc: Running vlc with the default interface. Use 'cvlc' to use vlc without interface.
[00007f9eb0004b70] gl gl: Initialized libplacebo v5.264.1 (API v264)
libva info: VA-API version 1.20.0
libva info: User environment variable requested driver 'nvidia'
libva info: Trying to open /run/opengl-driver/lib/dri/nvidia_drv_video.so
libva info: Found init function __vaDriverInit_1_0
libva info: va_openDriver() returns 0
[00007f9eb0004b70] glconv_vaapi_x11 gl error: vaDeriveImage: operation failed
[00007f9ec0000c70] main video output error: video output creation failed
[00007f9ec8c04af0] main decoder error: failed to create video output
[00007f9eb00f4690] gl gl: Initialized libplacebo v5.264.1 (API v264)
[00007f9ec8c04af0] avcodec decoder: Using NVIDIA VDPAU Driver Shared Library  545.29.06  Thu Nov 16 01:46:47 UTC 2023 for hardware decoding
[vp9 @ 0x7f9ec8c4bf40] Failed setup for format vdpau: hwaccel initialisation returned error.
[00007f9ec8c04af0] avcodec decoder error: existing hardware acceleration cannot be reused
[00007f9eb00f4690] gl gl: Initialized libplacebo v5.264.1 (API v264)
libva info: VA-API version 1.20.0
libva info: User environment variable requested driver 'nvidia'
libva info: Trying to open /run/opengl-driver/lib/dri/nvidia_drv_video.so
libva info: Found init function __vaDriverInit_1_0
libva info: va_openDriver() returns 0
[00007f9eb00f4690] glconv_vaapi_x11 gl error: vaDeriveImage: operation failed
[00007f9eb11aba00] gl gl: Initialized libplacebo v5.264.1 (API v264)
libva info: VA-API version 1.20.0
libva info: User environment variable requested driver 'nvidia'
libva info: Trying to open /run/opengl-driver/lib/dri/nvidia_drv_video.so
libva info: Found init function __vaDriverInit_1_0
libva info: va_openDriver() returns 0
[00007f9eb11aba00] glconv_vaapi_x11 gl error: vaDeriveImage: operation failed
[00007f9ec009fb40] main video output error: video output creation failed
[00007f9ec8c04af0] main decoder error: failed to create video output
[00007f9eb11aba00] gl gl: Initialized libplacebo v5.264.1 (API v264)
```

My system information is identical to the original report, including kernel version, so I won't repaste it. I am also using an Optimus laptop, but VLC is installed in configuration.nix via:
```
   environment.systemPackages = with pkgs; [
      vlc
   ];
```

Finally, the following are also set. The additions in hardware.oepngl.extraPackages were installed during my attempts to fix the problem, and did not change the behaviour in any way:
```
  environment.sessionVariables = rec {
    LIBVA_DRIVER_NAME="nvidia";
  };

  hardware.opengl = {
	  enable = true;
	  driSupport = true;
	  driSupport32Bit = true;
    extraPackages = with pkgs; [
      libva
      vaapiVdpau
      libvdpau-va-gl
    ];
  };
```

Finally, I can confirm that another video player (MPV) does not have any issues playing the segfaulting formats, but did not play them without the installed extraPackages.

Not sure if any of that was helpful, but hopefully?
