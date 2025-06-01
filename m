From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jq: 1.7.1 -> 1.8.0, modernize
Date: Sun, 01 Jun 2025 19:32:55 +0000
Message-ID: <412888.rc2119485801@nixpkgs.nixlore.dev>
In-Reply-To: <412888.patch.c5c96d02b137@nixpkgs.nixlore.dev>
References: <412888@nixpkgs.nixlore.dev> <412888.patch.c5c96d02b137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412888#discussion_r2119485801
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/jq/jq/package.nix b/pkgs/by-name/jq/jq/package.nix
> @@ -7,16 +7,18 @@
>    bison,
>    onigurumaSupport ? true,
>    oniguruma,
> +  tzdata,
> +  nix-update-script,
>  }:
>  
>  stdenv.mkDerivation rec {

If modernizing then we could switch to `finalAttrs:`. Also, `strictDeps` and `enableParallelBuilding` could be set.
