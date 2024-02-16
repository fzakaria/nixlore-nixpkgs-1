From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ffmpeg: use callPackages
Date: Fri, 16 Feb 2024 22:56:29 +0000
Message-ID: <289260.rc1493055869@nixpkgs.nixlore.dev>
In-Reply-To: <289260.patch.848bca474a63@nixpkgs.nixlore.dev>
References: <289260@nixpkgs.nixlore.dev> <289260.patch.848bca474a63@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289260#discussion_r1493055869
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ffmpeg/generic.nix b/pkgs/development/libraries/ffmpeg/generic.nix
> @@ -361,21 +364,61 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +      {
> +        name = "utils-fix_crash_in_ff_seek_frame_binary.patch";
> +        url = "https://git.ffmpeg.org/gitweb/ffmpeg.git/patch/ab792634197e364ca1bb194f9abe36836e42f12d";
> +        hash = "sha256-UxZ4VneZpw+Q/UwkEUDNdb2nOx1QnMrZ40UagspNTxI=";
> +        postFetch = ''
> +        substituteInPlace "$out" \
> +          --replace libavformat/seek.c libavformat/utils.c \
> +          --replace 'const AVInputFormat *const ' 'const AVInputFormat *'

How about using `--replace-fail` now that this is available?

```suggestion
          --replace-fail libavformat/seek.c libavformat/utils.c \
          --replace-fail 'const AVInputFormat *const ' 'const AVInputFormat *'
```
