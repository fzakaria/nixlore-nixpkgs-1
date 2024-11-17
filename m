From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] autoconf-archive: fix quoting of m4_fatal
Date: Sun, 17 Nov 2024 01:32:25 +0000
Message-ID: <355948.rc1845270296@nixpkgs.nixlore.dev>
In-Reply-To: <355948.rc1844485115@nixpkgs.nixlore.dev>
References: <355948@nixpkgs.nixlore.dev> <355948.rc1844485115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355948#discussion_r1845270296
X-GitHub-Login: corngood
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

I've updated this to include the patches in nixpkgs.  There were two other similar patches that were merged together, so I grabbed them all.

I think that's a good idea given these are small and it's a critical package.
