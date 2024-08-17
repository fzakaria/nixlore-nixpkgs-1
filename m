From: "ghpzin" <ghpzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fh: 0.1.10 -> 0.1.16, fix build
Date: Sat, 17 Aug 2024 22:45:48 +0000
Message-ID: <331327.rc1720845280@nixpkgs.nixlore.dev>
In-Reply-To: <331327.rc1720830105@nixpkgs.nixlore.dev>
References: <331327@nixpkgs.nixlore.dev> <331327.rc1720830105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331327#discussion_r1720845280
X-GitHub-Login: ghpzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/nix/fh/default.nix b/pkgs/tools/nix/fh/default.nix
> @@ -28,12 +29,17 @@ rustPlatform.buildRustPackage rec {
> [...]
>    ];
>  
> -  env = lib.optionalAttrs stdenv.isDarwin {
> -    NIX_CFLAGS_COMPILE = "-I${lib.getDev libcxx}/include/c++/v1";
> -  };
> +  env =
> +    {
> +      SSL_CERT_FILE = "${cacert}/etc/ssl/certs/ca-bundle.crt";

Seems to be enough, fixed
