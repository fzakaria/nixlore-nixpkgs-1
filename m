From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pngnq: fix with gcc 14
Date: Sat, 17 May 2025 13:52:27 +0000
Message-ID: <407972.rc2094128172@nixpkgs.nixlore.dev>
In-Reply-To: <407972.rc2094127878@nixpkgs.nixlore.dev>
References: <407972@nixpkgs.nixlore.dev> <407972.rc2094127878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407972#discussion_r2094128172
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pn/pngnq/package.nix b/pkgs/by-name/pn/pngnq/package.nix
> @@ -16,16 +16,20 @@ stdenv.mkDerivation rec {
>      sha256 = "1qmnnl846agg55i7h4vmrn11lgb8kg6gvs8byqz34bdkjh5gwiy1";
>    };
>  
> +  patches = [
> +    ./missing-includes.patch
> +  ];
> +
> +   env.NIX_CFLAGS_COMPILE = toString [

0Oops, fixed
