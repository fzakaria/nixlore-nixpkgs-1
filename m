From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] coreutils: Fix build on native FreeBSD
Date: Fri, 17 May 2024 23:04:34 +0000
Message-ID: <311764.rc1605604718@nixpkgs.nixlore.dev>
In-Reply-To: <311764.patch.6ece60868932@nixpkgs.nixlore.dev>
References: <311764@nixpkgs.nixlore.dev> <311764.patch.6ece60868932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311764#discussion_r1605604718
X-GitHub-Login: rhelmot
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

as per https://github.com/NixOS/nixpkgs/pull/311789/files/977ab5018bd37332386fd36af9227b7fa7d42eab#r1601167922
