From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: Jellyfin 10.10.0 & Jellyfin-ffmeg 7.0.2-5
Date: Mon, 04 Nov 2024 04:28:44 +0000
Message-ID: <353537.c2453807317@nixpkgs.nixlore.dev>
In-Reply-To: <353537@nixpkgs.nixlore.dev>
References: <353537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/353537#issuecomment-2453807317
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm seeing this same failure as the gist

```
error: builder for '/nix/store/n9vd6qaiyzkyc8jf09ikr07k3vm9wxs2-jellyfin-ffmpeg-7.0.2-5.drv' failed with exit code 2;
       last 25 log lines:
       > CC     libavcodec/libxevd.o
       > CC        libavcodec/libxeve.o
       > CC        libavcodec/libxvid.o
       > CC        libavcodec/libzvbi-teletextdec.o
       > CC    libavcodec/ljpegenc.o
       > CC       libavcodec/loco.o
       > CC   libavcodec/lossless_audiodsp.o
       > CC      libavcodec/lossless_videodsp.o
       > CC      libavcodec/lossless_videoencdsp.o
       > CC   libavcodec/lpc.o
       > CC    libavcodec/lscrdec.o
       > CC        libavcodec/lsp.o
       > CC    libavcodec/lzf.o
       > CC    libavcodec/lzw.o
       > CC    libavcodec/lzwenc.o
       > libavcodec/libxeve.c: In function 'get_conf':
       > libavcodec/libxeve.c:199:27: error: incompatible types when assigning to type 'XEVE_RATIONAL' {aka 'struct _XEVE_RATIONAL'} from type 'long int'
       >   199 |         cdsc->param.fps = lrintf(av_q2d(avctx->framerate));
       >       |                           ^~~~~~
       > libavcodec/libxeve.c: In function 'libxeve_encode':
       > libavcodec/libxeve.c:484:40: error: incompatible types when assigning to type 'int' from type 'XEVE_RATIONAL' {aka 'struct _XEVE_RATIONAL'}
       >   484 |                 avpkt->time_base.den = xectx->cdsc.param.fps;
       >       |                                        ^~~~~
       > make: *** [ffbuild/common.mak:82: libavcodec/libxeve.o] Error 1
       > make: *** Waiting for unfinished jobs....
       For full logs, run 'nix log /nix/store/n9vd6qaiyzkyc8jf09ikr07k3vm9wxs2-jellyfin-ffmpeg-7.0.2-5.drv'.
```
