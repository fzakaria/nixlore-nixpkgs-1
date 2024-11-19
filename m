From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oggvideotools: fix compilation with clang
Date: Tue, 19 Nov 2024 06:59:08 +0000
Message-ID: <357139.rc1847740841@nixpkgs.nixlore.dev>
In-Reply-To: <357139.patch.4548a003bc82@nixpkgs.nixlore.dev>
References: <357139@nixpkgs.nixlore.dev> <357139.patch.4548a003bc82@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357139#discussion_r1847740841
X-GitHub-Login: JohnRTitor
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

Why not upstream the patch?
