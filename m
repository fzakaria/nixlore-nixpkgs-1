From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vlc4: init at 4.0.0-unstable-2024-12-06
Date: Sun, 08 Dec 2024 04:59:10 +0000
Message-ID: <362352.c2525419125@nixpkgs.nixlore.dev>
In-Reply-To: <362352@nixpkgs.nixlore.dev>
References: <362352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362352#issuecomment-2525419125
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> [00007dd60a5fe628] xcb generic error: window not available
> wp_viewporter#58: error 0: the specified surface already has a viewport
> ```

Weird, I have entirely different error

```
VLC media player 4.0.0-dev Otto Chriek (revision c7bac983d56d8c9a786791603657567372c262f8)
[000000001f401830] main libvlc: Running vlc with the default interface. Use 'cvlc' to use vlc without interface.
libva info: VA-API version 1.22.0
libva info: User environment variable requested driver 'nvidia'
libva info: Trying to open /run/opengl-driver/lib/dri/nvidia_drv_video.so
libva info: Found init function __vaDriverInit_1_0
libva info: va_openDriver() returns 0
[000076db2d128d00] vaapi generic: Using VA-API NVDEC driver [direct backend]
[000076db2d12e310] glinterop_vaapi gl error: vaDeriveImage: operation failed
[000076db2d12e310] gl gl error: Could not create interop
[000076db2d130b30] glinterop_vaapi gl error: vaDeriveImage: operation failed
[000076db2d130b30] gles2 gl error: Could not create interop
[000076db7f7f48f8] xcb generic error: window not available
[000076db08000bb0] blend blend error: no matching alpha blending routine (chroma: YUVA -> VAOP)
[000076db08000bb0] main blend error: blending YUVA to VAOP failed
[000076db2d138f40] vaapi_filters filter error: vaDeriveImage: operation failed
[000076db08000bb0] blend blend error: no matching alpha blending routine (chroma: YUVA -> VAOP)
[000076db08000bb0] main blend error: blending YUVA to VAOP failed
[000076db08000bb0] blend blend error: no matching alpha blending routine (chroma: YUVA -> VAOP)
[000076db08000bb0] main blend error: blending YUVA to VAOP failed
[000076db08000bb0] blend blend error: no matching alpha blending routine (chroma: YUVA -> VAOP)
[000076db08000bb0] main blend error: blending YUVA to VAOP failed
[000076db08000bb0] blend blend error: no matching alpha blending routine (chroma: YUVA -> VAOP)
[000076db08000bb0] main blend error: blending YUVA to VAOP failed
[000076db08000bb0] blend blend error: no matching alpha blending routine (chroma: YUVA -> VAOP)
[000076db08000bb0] main blend error: blending YUVA to VAOP failed
```

What's your hardware? Mine: CPU AMD Ryzen 7 5800X, NVIDIA GeForce RTX 3070 (drivers 565.77), Kernel 6.12.1-zen1

(looks like my error is related to nvidia gpu only)

> A small nit at last: 4.0.0-unstable-* is not really following the version convention here, since there is no 4.0.0 release. It is probably debatable whether it should be 3.0.0-unstable-* or 0-unstable-*.

Yes, there is no tag for 4.0.0, but this is what upstream chooses for (e.g.) official nightly [snaps](https://snapcraft.io/vlc).

---

I also decided to compare build logs (precisely `./configure` logs) between [Ubuntu 24.04 git20241129](https://launchpadlibrarian.net/761052372/buildlog_ubuntu-noble-amd64.vlc_4.0.0~rc1~~git20241129+r104884+388~ubuntu24.04.1_BUILDING.txt.gz) logs and this build and [found](https://github.com/NixOS/nixpkgs/compare/716640a1c7c26aa0fbd84ae6c3d9afe6bfab6c0b..0e3d0ee72866ad8308c0a913997eb5e0bfd49f53) some libraries that we miss (though it didn't help for me). I am unsure if VLC really needs those libraries, but it increased derivation size by 0.5gb
