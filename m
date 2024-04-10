From: "Conni2461" <Conni2461@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mplayer: unstable-2022-02-03 -> 1.5
Date: Wed, 10 Apr 2024 09:30:07 +0000
Message-ID: <303030.rc1559138313@nixpkgs.nixlore.dev>
In-Reply-To: <303030.rc1559058544@nixpkgs.nixlore.dev>
References: <303030@nixpkgs.nixlore.dev> <303030.rc1559058544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303030#discussion_r1559138313
X-GitHub-Login: Conni2461
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mplayer/default.nix b/pkgs/applications/video/mplayer/default.nix
> @@ -1,4 +1,4 @@
> -{ config, lib, stdenv, fetchurl, fetchsvn, pkg-config, freetype, yasm, ffmpeg_4
> +{ config, lib, stdenv, fetchurl, pkg-config, freetype, yasm, ffmpeg_4

we would need to introduce a patch to fix this. it should compile with 5.0 but it doesnt with 5.1.4 because of the following error

```
av_helpers.c: In function 'mp_msp_av_log_callback':
av_helpers.c:54:32: error: 'const struct AVCodec' has no member named 'decode'
   54 |                     if(s->codec->decode)
      |                                ^~
av_helpers.c:57:32: error: 'const struct AVCodec' has no member named 'decode'
   57 |                     if(s->codec->decode)
```

it seems like this decode function was removed (or moved, not sure yet) here: https://github.com/FFmpeg/FFmpeg/commit/20f972701806be20a77f808db332d9489343bb78#diff-e2ffbd866f8196aea62dcc198390f6f5778c4fd3d0e53e5ca35d57fee2305d94L315-L328

i'll check if there is a patch available to fix this issue
