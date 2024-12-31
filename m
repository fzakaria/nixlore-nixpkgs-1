From: "Mx2uller" <Mx2uller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sview: init at 20_08
Date: Tue, 31 Dec 2024 11:47:34 +0000
Message-ID: <344922.c2566380739@nixpkgs.nixlore.dev>
In-Reply-To: <344922@nixpkgs.nixlore.dev>
References: <344922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344922#issuecomment-2566380739
X-GitHub-Login: Mx2uller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is it possible to test and build on my linux machine for darwin?

> For Darwin, I tried
> 
> ```diff
> diff --git a/pkgs/by-name/sv/sview/package.nix b/pkgs/by-name/sv/sview/package.nix
> index 7f62b2195278..b7ea2b9e977c 100644
> --- a/pkgs/by-name/sv/sview/package.nix
> +++ b/pkgs/by-name/sv/sview/package.nix
> @@ -46,6 +46,14 @@ stdenv.mkDerivation rec {
>      openal
>    ];
> 
> +  makeFlags = [
> +    "CC=${stdenv.cc.targetPrefix}cc"
> +    "CXX=${stdenv.cc.targetPrefix}c++"
> +    "LD=${stdenv.cc.targetPrefix}c++"
> +  ];
> +
> +  enableParallelBuilding = true;
> +
>    fontsConf = makeFontsConf {
>      fontDirectories = [
>        nanum
> @@ -80,6 +88,6 @@ stdenv.mkDerivation rec {
>      ];
>      maintainers = with maintainers; [ mx2uller ];
>      mainProgram = "sView";
> -    platforms = platforms.linux;
> +    platforms = platforms.unix;
>    };
>  }
> ```
> 
> However the build still fails due to missing `ibtool`.
