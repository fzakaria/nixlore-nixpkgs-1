From: "nmouha" <nmouha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] ffmpeg: fix segfault using libx265
Date: Wed, 19 Feb 2025 03:52:40 +0000
Message-ID: <383233.rc1960909921@nixpkgs.nixlore.dev>
In-Reply-To: <383233.rc1960847142@nixpkgs.nixlore.dev>
References: <383233@nixpkgs.nixlore.dev> <383233.rc1960847142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383233#discussion_r1960909921
X-GitHub-Login: nmouha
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

Thanks for the quick replies! I've changed the patch url from `github.com` to `git.ffmpeg.org`.

(To keep a clean diff, maybe it's best not to modify the existing `fetchpatch2` instances. If `fetchpatch2` is considered deprecated, then maybe the instances of `fetchpatch2` across nixpkgs can be refactored in a separate PR. This would require replacing `fetchpatch2` by `fetchpatch` and updating all the hashes.)
