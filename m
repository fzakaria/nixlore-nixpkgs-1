From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] octave: Do not --enable-link-all-dependencies on Darwin
Date: Fri, 27 Dec 2024 03:46:47 +0000
Message-ID: <368376.rc1898219640@nixpkgs.nixlore.dev>
In-Reply-To: <368376.rc1898184594@nixpkgs.nixlore.dev>
References: <368376@nixpkgs.nixlore.dev> <368376.rc1898184594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368376#discussion_r1898219640
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/octave/build-octave-package.nix b/pkgs/development/interpreters/octave/build-octave-package.nix
> @@ -123,6 +123,10 @@ stdenv.mkDerivation (
>        else
>          preBuild;
>  
> +    # Add Octave's shared objects to ld library path for some packages which
> +    # need to link their C/C++/Fortran code against Octave's internals.
> +    LD_LIBRARY_PATH = lib.makeLibraryPath nativeBuildInputs';
> +

looking at the darwin vs linux outputs with `NIX_DEBUG=1` can see that linux doesn't link to `-loctave` or `-octinterp`.  but sometimes darwin is fine. eg `polyboolmex.mex` seems to add `  -L/nix/store/svnxlwq9p3lpl3wjx70kx03qzf5zlhkw-octave-9.3.0/lib/octave/9.3.0` and builds but then comp_atrousfilterbank_td.oct comp_cellcoef2tf.oct comp_chirpzt.oct comp_col2diag.oct comp_dct.oct comp_dst.oct comp_dwilt.oct and comp_dwiltiii.oct don't and fail.
