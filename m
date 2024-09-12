From: "zilti" <zilti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Chicken: fix env vars
Date: Thu, 12 Sep 2024 14:18:03 +0000
Message-ID: <341237.rc1756967294@nixpkgs.nixlore.dev>
In-Reply-To: <341237.rc1756721756@nixpkgs.nixlore.dev>
References: <341237@nixpkgs.nixlore.dev> <341237.rc1756721756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341237#discussion_r1756967294
X-GitHub-Login: zilti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/chicken/5/chicken.nix b/pkgs/development/compilers/chicken/5/chicken.nix
> @@ -66,6 +66,16 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>    };
>  
> +  postInstall = ''
> +    for f in $out/bin/*
> +    do
> +      wrapProgram $f \
> +        --prefix CHICKEN_REPOSITORY_PATH : "$out/lib/chicken/${toString finalAttrs.binaryVersion}:$CHICKEN_REPOSITORY_PATH" \
> +        --prefix CHICKEN_INSTALL_PREFIX : "$out" \

I explained above what happens when it is not set. And no, it is not meant to be a single path, but a collection of search paths, like e.g. `$PATH`. Again, the same approach is already used in eggDerivation.nix.
