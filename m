From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fh: 0.1.10 -> 0.1.16, fix build
Date: Sat, 17 Aug 2024 20:31:56 +0000
Message-ID: <331327.rc1720830105@nixpkgs.nixlore.dev>
In-Reply-To: <331327.patch.b9cfdcdd0cae@nixpkgs.nixlore.dev>
References: <331327@nixpkgs.nixlore.dev> <331327.patch.b9cfdcdd0cae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331327#discussion_r1720830105
X-GitHub-Login: alyssais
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

Is adding `cacert` to `buildInputs` not enough?
