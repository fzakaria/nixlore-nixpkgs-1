From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] ncurses: fix splicing
Date: Thu, 02 Nov 2023 21:32:30 +0000
Message-ID: <265060.rc1380803338@nixpkgs.nixlore.dev>
In-Reply-To: <265060@nixpkgs.nixlore.dev>
References: <265060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265060#discussion_r1380803338
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ncurses/default.nix b/pkgs/development/libraries/ncurses/default.nix
> @@ -48,20 +48,17 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -    buildPackages.stdenv.cc
> -  ];
>  
>    nativeBuildInputs = [
>      pkg-config
>    ] ++ lib.optionals (stdenv.buildPlatform != stdenv.hostPlatform) [
> -    buildPackages.ncurses
> +    ncurses

```suggestion
   # for `tic`, build already depends on for build `cc` so it's weird the build doesn't just build `tic`.
    ncurses
```
