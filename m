From: "pcasaretto" <pcasaretto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lnav: add prql support
Date: Mon, 02 Dec 2024 13:40:58 +0000
Message-ID: <349284.rc1865871941@nixpkgs.nixlore.dev>
In-Reply-To: <349284.rc1862482456@nixpkgs.nixlore.dev>
References: <349284@nixpkgs.nixlore.dev> <349284.rc1862482456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349284#discussion_r1865871941
X-GitHub-Login: pcasaretto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ln/lnav/package.nix b/pkgs/by-name/ln/lnav/package.nix
> @@ -48,10 +54,18 @@ stdenv.mkDerivation rec {
> [...]
> -    gpm
>      libarchive
> +  ] ++ lib.optionals (!stdenv.isDarwin) [
> +    gpm
>    ];
>  
> +  cargoDeps = rustPlatform.fetchCargoVendor {
> +    src = "${src}/src/third-party/prqlc-c";

I expected the change to invalidate the cache. Why wasn't that the case?
