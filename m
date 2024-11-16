From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] autoconf-archive: fix quoting of m4_fatal
Date: Sat, 16 Nov 2024 23:54:14 +0000
Message-ID: <355948.rc1845261081@nixpkgs.nixlore.dev>
In-Reply-To: <355948.rc1844485115@nixpkgs.nixlore.dev>
References: <355948@nixpkgs.nixlore.dev> <355948.rc1844485115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355948#discussion_r1845261081
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/autoconf-archive/package.nix b/pkgs/by-name/au/autoconf-archive/package.nix
> @@ -9,6 +9,15 @@ stdenv.mkDerivation rec {
>      hash = "sha256-e81dABkW86UO10NvT3AOPSsbrePtgDIZxZLWJQKlc2M=";
>    };
>  
> +  patches = [
> +    # fix https://bugs.gentoo.org/941845
> +    (fetchurl {

If there would be a circular dependency with a fetcher, we generally include patches directly in Nixpkgs. Using `fetchurl` for patches means that the patch might become unreproducible if the upstream service changes
