From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] bitwuzla: fix `kissat not compiled in` error
Date: Mon, 21 Apr 2025 00:55:18 +0000
Message-ID: <400299.rc2051850094@nixpkgs.nixlore.dev>
In-Reply-To: <400299.rc2051722161@nixpkgs.nixlore.dev>
References: <400299@nixpkgs.nixlore.dev> <400299.rc2051722161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400299#discussion_r2051850094
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bitwuzla/package.nix b/pkgs/by-name/bi/bitwuzla/package.nix
> @@ -12,11 +12,40 @@
> [...]
> +  kissat,
>    zlib,
>    pkg-config,
>    cmake,
>  }:
>  
> +let
> +  kissatPkgConfig = stdenv.mkDerivation {

The kissat missing `.pc` is a universal problem, and should be solved by adding the files to kissat itself, not adding to every package that depends on it.

But I doubt if the original repo doesn't include a pkg-config file, where is it expected to come from?
