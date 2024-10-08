From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] styluslabs-write: init at 2024-10-12
Date: Tue, 08 Oct 2024 04:56:42 +0000
Message-ID: <346463.rc1791189097@nixpkgs.nixlore.dev>
In-Reply-To: <346463.r2353384650@nixpkgs.nixlore.dev>
References: <346463@nixpkgs.nixlore.dev> <346463.r2353384650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346463#discussion_r1791189097
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/styluslabs-write3/package.nix b/pkgs/by-name/st/styluslabs-write3/package.nix
> @@ -0,0 +1,112 @@
> [...]
> +  };
> +
> +  postPatch = ''
> +    # export SDL_LIBS=$(sdl2-config --static-libs)
> +    export SDL_LIBS="$(sdl2-config --libs) -lX11 -lXcursor -lXi"
> +    substituteInPlace syncscribble/Makefile \
> +        --replace-fail 'LIBS = ../SDL/$(BUILDDIR)/libSDL2.a' "" \
> +        --replace-fail 'LIBS += -pthread -ldl -lX11 -lXi' "LIBS += \$(SDL_LIBS)"

This whole thing would be better solved by making the Makefile run `sdl2-config` on its own.

I also think a patch would be easier to understand here and upstream would likely want it too. Please send it to them.
