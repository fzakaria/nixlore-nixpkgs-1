From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libvisual: remove SDL dependency and refactor
Date: Sat, 08 Mar 2025 21:11:41 +0000
Message-ID: <384912.rc1986156023@nixpkgs.nixlore.dev>
In-Reply-To: <384912.rc1986128459@nixpkgs.nixlore.dev>
References: <384912@nixpkgs.nixlore.dev> <384912.rc1986128459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384912#discussion_r1986156023
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libvisual/package.nix b/pkgs/by-name/li/libvisual/package.nix
> @@ -32,27 +35,32 @@ stdenv.mkDerivation rec {
> [...]
>      autoreconfHook
>      autoconf-archive
> -    pkg-config
> -  ];
> -  buildInputs = [
> -    SDL
> -    glib
> +    pkgconf

I am currently working on a treewide replace of `SDL` -> `SDL_compat` (which, because of cyclic dependencies, relies on this PR being merged).

I noticed the issue with `pkg-config` too and am currently trying a workaround in `SDL_compat`.
