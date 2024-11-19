From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oggvideotools: fix compilation with clang
Date: Tue, 19 Nov 2024 11:14:32 +0000
Message-ID: <357139.rc1848156227@nixpkgs.nixlore.dev>
In-Reply-To: <357139.rc1847740841@nixpkgs.nixlore.dev>
References: <357139@nixpkgs.nixlore.dev> <357139.rc1847740841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357139#discussion_r1848156227
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/og/oggvideotools/package.nix b/pkgs/by-name/og/oggvideotools/package.nix
> @@ -27,13 +27,29 @@ stdenv.mkDerivation rec {
> [...]
>        extraPrefix = "";
>      })
> +
> +    # Fixes compilation on Clang:
> +    # src/effect/pictureBlend.cpp:28:11: error: no matching conversion for functional-style cast from 'const char[39]' to 'OggException'
> +    #
> +    # For some reason this is required on Clang but not GCC, most other files have string.h included via other headers anyways.
> +    ./fix-clang.patch

The last commit was 8 years ago. It looks like the main activity the project gets is @trofi [reporting compile failures](https://sourceforge.net/p/oggvideotools/bugs/). (Though other distros do package this, so it could potentially reduce some work to post the patch there if they’re checking. Most of them don’t care about Clang, though.)
