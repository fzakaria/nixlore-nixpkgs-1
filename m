From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lnav: add prql support
Date: Tue, 03 Dec 2024 18:29:21 +0000
Message-ID: <349284.rc1868212263@nixpkgs.nixlore.dev>
In-Reply-To: <349284.rc1862482456@nixpkgs.nixlore.dev>
References: <349284@nixpkgs.nixlore.dev> <349284.rc1862482456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349284#discussion_r1868212263
X-GitHub-Login: Atemu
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

Because the FOD hash was still the same. Once a FOD with the same hash and name exists in the Nix store, Nix will not attempt to realise it again.
