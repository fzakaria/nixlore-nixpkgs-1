From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] cygwin: add as a cross-compilation target, and get bash.exe to compile
Date: Thu, 19 Dec 2024 09:32:22 +0000
Message-ID: <354137.rc1891436554@nixpkgs.nixlore.dev>
In-Reply-To: <354137.patch.12c6e6224f25@nixpkgs.nixlore.dev>
References: <354137@nixpkgs.nixlore.dev> <354137.patch.12c6e6224f25@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354137#discussion_r1891436554
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/common/configure-flags.nix b/pkgs/development/compilers/gcc/common/configure-flags.nix
> @@ -242,6 +242,10 @@ let
>        #   cc1: error: fp software completion requires '-mtrap-precision=i' [-Werror]
>        "--disable-werror"
>      ]
> +    ++ lib.optionals targetPlatform.isCygwin [
> +      # doesn't cross-compile under Cygwin

Do you mean "for Cygwin" (when running under some other platform)? Otherwise the check is wrong.
