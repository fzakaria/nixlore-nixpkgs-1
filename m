From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] coreutils: Fix build on native FreeBSD
Date: Sat, 18 May 2024 07:07:12 +0000
Message-ID: <311764.rc1605690685@nixpkgs.nixlore.dev>
In-Reply-To: <311764.rc1605604718@nixpkgs.nixlore.dev>
References: <311764@nixpkgs.nixlore.dev> <311764.rc1605604718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311764#discussion_r1605690685
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/coreutils/default.nix b/pkgs/tools/misc/coreutils/default.nix
> @@ -99,13 +99,12 @@ stdenv.mkDerivation rec {
> [...]
> -    # autoreconfHook is due to patch, normally only needed for cygwin
> -    autoreconfHook
>      perl
>      xz.bin
>    ]
>    ++ optionals stdenv.hostPlatform.isCygwin [
>      # due to patch
> +    autoreconfHook

Separate commit?  Doesn't really belong in one called "disable single-binary on native FreeBSD".
