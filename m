From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] firefox-unwrapped: 121.0.1 -> 122.0
Date: Sun, 04 Feb 2024 11:20:43 +0000
Message-ID: <283010.c1925707604@nixpkgs.nixlore.dev>
In-Reply-To: <283010@nixpkgs.nixlore.dev>
References: <283010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283010#issuecomment-1925707604
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that the breakage is subtle: the preview screen shows camera capture just fine, but actual video others see (or test recording writes) is black.

I think `libvpx` is not hardware-specific. My guess would be that camera/firefox/libvpx/meet-server(?) do not always agree on the video encoding settings and sometimes stream something that meet-server does not understand. Perhaps not all camera outputs are affected. `v4l2-ctl --all` says my one is:

```
Format Video Capture:
        Width/Height      : 1280/720
        Pixel Format      : 'MJPG' (Motion-JPEG)
        Field             : None
        Bytes per Line    : 0
        Size Image        : 816000
        Colorspace        : sRGB
        Transfer Function : Rec. 709
        YCbCr/HSV Encoding: ITU-R 601
        Quantization      : Default (maps to Full Range)
        Flags             :
```
