From: "harvii" <harvii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Recent update causes VLC to segfault
Date: Wed, 26 Jun 2024 14:24:31 +0000
Message-ID: <283083.c2191848070@nixpkgs.nixlore.dev>
In-Reply-To: <283083@nixpkgs.nixlore.dev>
References: <283083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/283083#issuecomment-2191848070
X-GitHub-Login: harvii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a quick test, I added this to my config:
```
  hardware.graphics.extraPackages = pkgs.lib.mkForce (with pkgs; [
    (
      if (lib.versionOlder (lib.versions.majorMinor lib.version) "23.11")
      then vaapiIntel
      else intel-vaapi-driver
    )
    intel-media-driver
  ]);
```

Now the stock VLC package (without overriding ffmpeg) works, however, I'm not sure if it's using hardware acceleration; here's the output:
```
[00000000007ce520] main libvlc: Running vlc with the default interface. Use 'cvlc' to use vlc without interface.
[0000000000860e00] main playlist: playlist is empty
[000000000089b110] main audio output error: too low audio sample frequency (0)
[00007f2e08dab6c0] main decoder error: failed to create audio output
[000000000089b110] vlcpulse audio output error: digital pass-through stream connection failure: Input/Output error
[000000000089b110] main audio output error: module not functional
[00007f2e08dab6c0] main decoder error: failed to create audio output
[00007f2df4004cd0] gl gl: Initialized libplacebo v5.264.1 (API v264)
libva info: VA-API version 1.21.0
libva info: Trying to open /run/opengl-driver/lib/dri/iHD_drv_video.so
libva info: Found init function __vaDriverInit_1_21
libva info: va_openDriver() returns 0
[00007f2df4004cd0] gl gl: Initialized libplacebo v5.264.1 (API v264)
Failed to open VDPAU backend libvdpau_va_gl.so: cannot open shared object file: No such file or directory
[00007f2df4004cd0] gl gl: Initialized libplacebo v5.264.1 (API v264)
```

Here's the output using the above config and `ffmpeg_4` override:
```
VLC media player 3.0.21 Vetinari (revision 3.0.21-0-gdd8bfdbabe8)
[0000000000807520] main libvlc: Running vlc with the default interface. Use 'cvlc' to use vlc without interface.
[000000000089a3d0] main playlist: playlist is empty
[00000000008d46f0] main audio output error: too low audio sample frequency (0)
[00007f620cd2de70] main decoder error: failed to create audio output
[00000000008d46f0] vlcpulse audio output error: digital pass-through stream connection failure: Input/Output error
[00000000008d46f0] main audio output error: module not functional
[00007f620cd2de70] main decoder error: failed to create audio output
[00007f61f0004ca0] gl gl: Initialized libplacebo v5.264.1 (API v264)
libva info: VA-API version 1.21.0
libva info: Trying to open /run/opengl-driver/lib/dri/iHD_drv_video.so
libva info: Found init function __vaDriverInit_1_21
libva info: va_openDriver() returns 0
[00007f620cc18a90] avcodec decoder: Using Intel iHD driver for Intel(R) Gen Graphics - 24.2.1 () for hardware decoding
```
