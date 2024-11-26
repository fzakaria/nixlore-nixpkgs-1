From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ninvaders: init at 0.1.1
Date: Tue, 26 Nov 2024 17:39:07 +0000
Message-ID: <359342.rc1858982038@nixpkgs.nixlore.dev>
In-Reply-To: <359342.r2462280336@nixpkgs.nixlore.dev>
References: <359342@nixpkgs.nixlore.dev> <359342.r2462280336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359342#discussion_r1858982038
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/ninvaders/ninvaders.nix b/pkgs/games/ninvaders/ninvaders.nix
> @@ -0,0 +1,78 @@
> [...]
> +  #  --subst-var CFLAGS --subst-var-by "-I${ncurses.dev}/include" \
> +  # --subst-var LIBS --subst-var-by "-L${ncurses.out}/lib -lncurses";
> +  #fi
> +  #'';
> +
> +  configurePhase = ''
> +    chmod +x ./configure
> +    ./configure --prefix=$out \

This should not be necessary. If the original configure script is not executable somehow, just chmod in postPatch or preConfigure
