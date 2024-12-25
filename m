From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] deno: fix clang build failure
Date: Wed, 25 Dec 2024 12:42:09 +0000
Message-ID: <368102.rc1897352838@nixpkgs.nixlore.dev>
In-Reply-To: <368102.rc1897336804@nixpkgs.nixlore.dev>
References: <368102@nixpkgs.nixlore.dev> <368102.rc1897336804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368102#discussion_r1897352838
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/deno/package.nix b/pkgs/by-name/de/deno/package.nix
> @@ -46,12 +50,19 @@ rustPlatform.buildRustPackage rec {
> [...]
>  
> +  buildInputs =
> +    [ libffi ]
> +    ++ lib.optionals stdenv.hostPlatform.isDarwin [
> +      apple-sdk_11
> +      # V8 supports 10.15+; binary references `aligned_alloc` directly
> +      (darwinMinVersionHook "10.15")
> +    ];

it can be removed. it was probably just added for x64 darwin to bump it the least amount to get things to compile. but everything is at 11 now so I can't see the point in lowering it.
