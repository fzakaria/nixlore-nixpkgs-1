From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libtiff: 4.5.1 -> 4.6.0
Date: Fri, 20 Oct 2023 09:21:15 +0000
Message-ID: <261791.c1772381819@nixpkgs.nixlore.dev>
In-Reply-To: <261791@nixpkgs.nixlore.dev>
References: <261791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261791#issuecomment-1772381819
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is an `--enable-tools-unsupported` flag that brings back `tiff2pdf` and `tiff2ps`.

But the `archive/tools` does not even have a build system plumbing. Those are:

```
bmp2tiff.c  pal2rgb.c     raw2tiff.c   thumbnail.c  tiffcrop.c    ycbcr.c
fax2ps.c    ppm2tiff.c    rgb2ycbcr.c  tiff2bw.c    tiffdither.c
fax2tiff.c  ras2tiff.c    sgi2tiff.c   tiff2rgba.c  tiffgt.c
gif2tiff.c  rasterfile.h  sgisv.c      tiffcmp.c    tiffmedian.c
```

I would say it's not worth bringing those back if upstream does not consider them to be maintained. But my use of `libtiff` is minor and is limited by what other packages pull in as a dependency.
