From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doom64ex-minus: init at 1
Date: Thu, 05 Jun 2025 18:37:15 +0000
Message-ID: <303690.rc2129779486@nixpkgs.nixlore.dev>
In-Reply-To: <303690.patch.2e63e5e51d23@nixpkgs.nixlore.dev>
References: <303690@nixpkgs.nixlore.dev> <303690.patch.2e63e5e51d23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303690#discussion_r2129779486
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/doom64ex-minus/package.nix b/pkgs/by-name/do/doom64ex-minus/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +    fluidsynth
> +    libGL
> +    libpng
> +    sdl3
> +  ];
> +
> +  makeFlags = [ "PREFIX=${placeholder "out"}" ];
> +

Turns out we have to special case darwin because `libGL` does not provide pkg-config file there. These two additions should make it build.

```suggestion
  env = lib.optionalAttrs stdenv.hostPlatform.isDarwin { LDFLAGS = "-framework OpenGL"; };
  preBuild = lib.optionalString stdenv.hostPlatform.isDarwin ''
    buildFlagsArray+=('LIBS=sdl3 fluidsynth libpng')
  '';

```
