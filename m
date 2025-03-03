From: "nmouha" <nmouha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg: 7.1 -> 7.1.1
Date: Mon, 03 Mar 2025 16:15:25 +0000
Message-ID: <386577.rc1977796731@nixpkgs.nixlore.dev>
In-Reply-To: <386577.rc1977064065@nixpkgs.nixlore.dev>
References: <386577@nixpkgs.nixlore.dev> <386577.rc1977064065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386577#discussion_r1977796731
X-GitHub-Login: nmouha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ffmpeg/generic.nix b/pkgs/development/libraries/ffmpeg/generic.nix
> @@ -464,9 +464,10 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>        })
>      ]
> -    ++ optionals (lib.versionAtLeast version "7.1") [
> +    ++ optionals (lib.versionAtLeast version "7.1" && lib.versionOlder version "7.1.1") [
>        ./fix-fate-ffmpeg-spec-disposition-7.1.patch
> -
> +    ]
> +    ++ optionals (lib.versionAtLeast version "7.1.1") [

First, I should point out that `./fix-fate-ffmpeg-spec-disposition-7.1.patch` is [included in 7.1.1](https://git.ffmpeg.org/gitweb/ffmpeg.git/patch/9fbbd924f2863312b41303a48705b252b7ee1193) but not in 7.1.

What happens is that this patch must be included in 7.1 to avoid a build error for HandBrake (which does version pinning to FFmpeg 7.1), and possibly other non-nixpkgs packages that might rely on the `ffmpeg/generic.nix` interface (as discussed in #383233).

However, this patch must be excluded from 7.1.1, because applying the same patch twice results in a build error.
