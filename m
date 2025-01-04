From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flint3: 3.0.1 -> 3.1.2, import C99 compliance patch
Date: Sat, 04 Jan 2025 13:58:09 +0000
Message-ID: <369978.rc1903103622@nixpkgs.nixlore.dev>
In-Reply-To: <369978.patch.f65cd8f96e23@nixpkgs.nixlore.dev>
References: <369978@nixpkgs.nixlore.dev> <369978.patch.f65cd8f96e23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369978#discussion_r1903103622
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/flint/3.nix b/pkgs/development/libraries/flint/3.nix
> @@ -61,7 +67,9 @@ stdenv.mkDerivation rec {
>  
>    # We're not using autoreconfHook because flint's bootstrap
>    # script calls autoreconf, among other things.
> -  preConfigurePhase = ''
> +  preConfigure = ''
> +    # the following configure.ac fix is only needed for flint 3.1.X
> +    sed -i 's/if "$ac_cv_prog_cxx_g" = "yes"/if test "$ac_cv_prog_cxx_g" = "yes"/' configure.ac

Upstreamed at https://github.com/flintlib/flint/pull/2132
