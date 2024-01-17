From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pfft: init at 1.0.8-alpha; pnfft: init at 1.0.7-alpha
Date: Wed, 17 Jan 2024 10:21:08 +0000
Message-ID: <280309.rc1455170705@nixpkgs.nixlore.dev>
In-Reply-To: <280309.patch.1bb7e6e5d30c@nixpkgs.nixlore.dev>
References: <280309@nixpkgs.nixlore.dev> <280309.patch.1bb7e6e5d30c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280309#discussion_r1455170705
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

the include paths should be picked up automatically, when you put `fftw'` and `pfft'` in `buildInputs`?
