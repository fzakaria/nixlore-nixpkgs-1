From: "wrocketdev" <wrocketdev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jellyfin: 10.9.11 -> 10.10.0
Date: Sun, 03 Nov 2024 15:35:43 +0000
Message-ID: <351966.c2453469167@nixpkgs.nixlore.dev>
In-Reply-To: <351966@nixpkgs.nixlore.dev>
References: <351966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351966#issuecomment-2453469167
X-GitHub-Login: wrocketdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can confirm, jellyfin-ffmpeg-7.0.2-5 no building.

```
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
error: 1 dependencies of derivation '/nix/store/s13zkd4ln6pppk3za5hvl7iq47zk77pq-jellyfin-10.10.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/8qlyiriaqsblwya37zj2v4wwqccvbl5l-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/hqxkyqzi3p8ippfgcwcdb45wzd6896r6-nixos-system-serveur-24.11.20241102.7ffd9ae.drv' failed to build
┏━ 1 Errors: 
 ⋮ 
┃        > CC   libavcodec/libxevd.o
┃        > CC   libavcodec/libxeve.o
┃        > CC   libavcodec/libxvid.o
┃        > libavcodec/libxeve.c: In function 'get_conf':
┃        > libavcodec/libxeve.c:199:27: error: incompatible types when assigning to type 'XEVE_RATIONAL' {aka 'struct _XEVE_RATIONAL'} from type 'long int'
┃        >   199 |         cdsc->param.fps = lrintf(av_q2d(avctx->framerate));
┃        >       |                           ^~~~~~
┃        > libavcodec/libxeve.c: In function 'libxeve_encode':
┃        > libavcodec/libxeve.c:484:40: error: incompatible types when assigning to type 'int' from type 'XEVE_RATIONAL' {aka 'struct _XEVE_RATIONAL'}
┃        >   484 |                 avpkt->time_base.den = xectx->cdsc.param.fps;
┃        >       |                                        ^~~~~
┃        > make: *** [ffbuild/common.mak:82: libavcodec/libxeve.o] Error 1
┃        > make: *** Waiting for unfinished jobs....
┃        For full logs, run 'nix log /nix/store/n9vd6qaiyzkyc8jf09ikr07k3vm9wxs2-jellyfin-ffmpeg-7.0.2-5.drv'.
```
