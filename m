From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] armagetronad: 0.2.9.1.0 -> 0.2.9.1.1 + refactor
Date: Fri, 27 Oct 2023 00:27:28 +0000
Message-ID: <263675.rc1373955047@nixpkgs.nixlore.dev>
In-Reply-To: <263675.patch.6f41e0b9aff3@nixpkgs.nixlore.dev>
References: <263675@nixpkgs.nixlore.dev> <263675.patch.6f41e0b9aff3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263675#discussion_r1373955047
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/armagetronad/default.nix b/pkgs/games/armagetronad/default.nix
> @@ -1,42 +1,77 @@
> [...]
> +      buildInputs = [ libxml2 zlib ]
> +        ++ lib.optionals (!dedicatedServer) [ SDL SDL_image libxml2 libjpeg libpng libGLU libGL ];
> +
> +      # Just use make all.
> +      buildPhase = "make -j";
> +
> +      # Don't parallelize this to avoid a race.
> +      installPhase = "make -j1 install";

Is there a nicer way to ask stdenv to enable parallel building but not for make install?
