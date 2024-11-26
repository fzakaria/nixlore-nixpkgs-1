From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ninvaders: init at 0.1.1
Date: Tue, 26 Nov 2024 17:39:38 +0000
Message-ID: <359342.rc1858982708@nixpkgs.nixlore.dev>
In-Reply-To: <359342.r2462280336@nixpkgs.nixlore.dev>
References: <359342@nixpkgs.nixlore.dev> <359342.r2462280336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359342#discussion_r1858982708
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/ninvaders/ninvaders.nix b/pkgs/games/ninvaders/ninvaders.nix
> @@ -0,0 +1,78 @@
> [...]
> +      CC=${stdenv.cc} \
> +      CFLAGS="-I${ncurses.dev}/include" \
> +      LDFLAGS="-L${ncurses.out}/lib -lncurses"
> +  '';
> +
> +  buildPhase = ''
> +    make CFLAGS="-g -O2 -fcommon -Wno-stringop-overflow -Wno-unused-result"
> +  '';

Set `env.NIX_CFLAGS_COMPILE` instead (also, omit the performance flags, those are set by default)
