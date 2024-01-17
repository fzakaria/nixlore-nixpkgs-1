From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pfft: init at 1.0.8-alpha; pnfft: init at 1.0.7-alpha
Date: Wed, 17 Jan 2024 16:02:13 +0000
Message-ID: <280309.rc1455944216@nixpkgs.nixlore.dev>
In-Reply-To: <280309.rc1455170705@nixpkgs.nixlore.dev>
References: <280309@nixpkgs.nixlore.dev> <280309.rc1455170705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280309#discussion_r1455944216
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pn/pnfft/package.nix b/pkgs/by-name/pn/pnfft/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +  nativeBuildInputs = [
> +    autoconf
> +    automake
> +    libtool
> +  ];
> +
> +  preConfigure = ''
> +    export FCFLAGS="-I${lib.getDev fftw'}/include -I${lib.getDev pfft'}/include"

The compiler wrapper for gfortran should add the `-I` options automatically from the packages in `buildInputs`. I am not sure why this does not work in this case.
