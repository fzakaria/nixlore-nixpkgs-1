From: "harvii" <harvii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Recent update causes VLC to segfault
Date: Tue, 25 Jun 2024 20:03:59 +0000
Message-ID: <283083.c2189870552@nixpkgs.nixlore.dev>
In-Reply-To: <283083@nixpkgs.nixlore.dev>
References: <283083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/283083#issuecomment-2189870552
X-GitHub-Login: harvii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like this is still happening with the latest version:
```
VLC media player 3.0.21 Vetinari (revision 3.0.21-0-gdd8bfdbabe8)
[0000000001dcd520] main libvlc: Running vlc with the default interface. Use 'cvlc' to use vlc without interface.
[0000000001e5fe00] main playlist: playlist is empty
[0000000001e9a110] main audio output error: too low audio sample frequency (0)
[00007fc3f0daae60] main decoder error: failed to create audio output
[0000000001e9a110] vlcpulse audio output error: digital pass-through stream connection failure: Input/Output error
[0000000001e9a110] main audio output error: module not functional
[00007fc3f0daae60] main decoder error: failed to create audio output
[00007fc3d8004cd0] gl gl: Initialized libplacebo v5.264.1 (API v264)
libva info: VA-API version 1.21.0
libva info: Trying to open /run/opengl-driver/lib/dri/iHD_drv_video.so
libva info: Found init function __vaDriverInit_1_21
libva info: va_openDriver() returns 0
[00007fc3d8004cd0] gl gl: Initialized libplacebo v5.264.1 (API v264)
libva info: VA-API version 1.21.0
libva info: Trying to open /run/opengl-driver/lib/dri/iHD_drv_video.so
libva info: Found init function __vaDriverInit_1_21
libva info: va_openDriver() returns 0
[00007fc3f0c10380] avcodec decoder: Using OpenGL/VAAPI backend for VDPAU for hardware decoding
Segmentation fault (core dumped)
```
My system info:
```
 - host os: `Linux 6.6.35, NixOS, 24.05 (Uakari), 24.05.2028.e4509b3a560c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - channels(root): `"nixos-24.05, nixos-hardware, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
I'm able to fix it by reverting to `ffmpeg_4` via:
`(vlc.override {ffmpeg = pkgs.ffmpeg_4;})`

This is the output using `ffmpeg_4`:
```
VLC media player 3.0.21 Vetinari (revision 3.0.21-0-gdd8bfdbabe8)
[000000000098f520] main libvlc: Running vlc with the default interface. Use 'cvlc' to use vlc without interface.
[0000000000a223d0] main playlist: playlist is empty
[0000000000a5c6f0] main audio output error: too low audio sample frequency (0)
[00007f9950d76330] main decoder error: failed to create audio output
[0000000000a5c6f0] vlcpulse audio output error: digital pass-through stream connection failure: Input/Output error
[0000000000a5c6f0] main audio output error: module not functional
[00007f9950d76330] main decoder error: failed to create audio output
[00007f9934004ca0] gl gl: Initialized libplacebo v5.264.1 (API v264)
libva info: VA-API version 1.21.0
libva info: Trying to open /run/opengl-driver/lib/dri/iHD_drv_video.so
libva info: Found init function __vaDriverInit_1_21
libva info: va_openDriver() returns 0
[00007f9950c5afa0] avcodec decoder: Using Intel iHD driver for Intel(R) Gen Graphics - 24.2.1 () for hardware decoding
```
VLC maintainers recommend removing `libvdpau-va-gl` ([here](https://code.videolan.org/videolan/vlc/-/issues/27219) and [here](https://code.videolan.org/videolan/vlc/-/issues/27433)) but I'm not sure how to do that since I'm using the Framework 'nixos-hardware' modules.
