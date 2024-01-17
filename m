From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pfft: init at 1.0.8-alpha; pnfft: init at 1.0.7-alpha
Date: Wed, 17 Jan 2024 16:07:12 +0000
Message-ID: <280309.rc1455956574@nixpkgs.nixlore.dev>
In-Reply-To: <280309.rc1455170705@nixpkgs.nixlore.dev>
References: <280309@nixpkgs.nixlore.dev> <280309.rc1455170705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280309#discussion_r1455956574
X-GitHub-Login: hmenke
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

Maybe because it uses `mpif90` instead of `gfortran`? I'm only guessing.
