From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] ffmpeg: fix segfault using libx265
Date: Thu, 20 Feb 2025 10:41:37 +0000
Message-ID: <383233.rc1963316351@nixpkgs.nixlore.dev>
In-Reply-To: <383233.rc1960847142@nixpkgs.nixlore.dev>
References: <383233@nixpkgs.nixlore.dev> <383233.rc1960847142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383233#discussion_r1963316351
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ffmpeg/generic.nix b/pkgs/development/libraries/ffmpeg/generic.nix
> @@ -472,6 +472,11 @@ stdenv.mkDerivation (finalAttrs: {
>          url = "https://gitlab.archlinux.org/archlinux/packaging/packages/ffmpeg/-/raw/a02c1a15706ea832c0d52a4d66be8fb29499801a/add-av_stream_get_first_dts-for-chromium.patch";
>          hash = "sha256-DbH6ieJwDwTjKOdQ04xvRcSLeeLP2Z2qEmqeo8HsPr4=";
>        })
> +      # Fix https://github.com/NixOS/nixpkgs/issues/383210
> +      (fetchpatch2 {
> +        url = "https://github.com/FFmpeg/FFmpeg/commit/099f88b8641dfc299f3896d17d9addc5b9ae7799.patch";
> +        hash = "sha256-T9wmV1r0IOnV35pii6JkMkHMs3d4v1Ap1/Hd8FPi/pE=";

Since you're using a patch source other than github now, using fetchpatch2 is fine and even preferred I think. It'd clean up the diff a little but that's a nit.
