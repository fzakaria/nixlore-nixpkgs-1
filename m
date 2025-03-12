From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] starpu: init at 1.4.7
Date: Wed, 12 Mar 2025 13:06:45 +0000
Message-ID: <384975.rc1991463631@nixpkgs.nixlore.dev>
In-Reply-To: <384975.patch.660e51dd5f7f@nixpkgs.nixlore.dev>
References: <384975@nixpkgs.nixlore.dev> <384975.patch.660e51dd5f7f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384975#discussion_r1991463631
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/starpu/package.nix b/pkgs/by-name/st/starpu/package.nix
> @@ -0,0 +1,107 @@
> [...]
> +  libX11,
> +  fftw,
> +  fftwFloat, # Same than previous but with float precision
> +  pkg-config,
> +  libtool,
> +  autoconf,
> +  automake,
> +  simgrid ? null, # Can be null because Simgrid is optional

I think you could drop `? null` here. If the argument is not used it won't be built or evaluated.
