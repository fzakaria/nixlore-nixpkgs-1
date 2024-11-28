From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lnav: add prql support
Date: Thu, 28 Nov 2024 16:42:47 +0000
Message-ID: <349284.rc1862482456@nixpkgs.nixlore.dev>
In-Reply-To: <349284.patch.13cbe83728ed@nixpkgs.nixlore.dev>
References: <349284@nixpkgs.nixlore.dev> <349284.patch.13cbe83728ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349284#discussion_r1862482456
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

Does it need this even if the `cargoRoot` is specified? If so, that should probably be fixed.
