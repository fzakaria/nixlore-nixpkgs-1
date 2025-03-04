From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sdl3-image: init at 3.2.4
Date: Tue, 04 Mar 2025 16:17:35 +0000
Message-ID: <384531.rc1979783820@nixpkgs.nixlore.dev>
In-Reply-To: <384531.rc1978326385@nixpkgs.nixlore.dev>
References: <384531@nixpkgs.nixlore.dev> <384531.rc1978326385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384531#discussion_r1979783820
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sd/sdl3-image/package.nix b/pkgs/by-name/sd/sdl3-image/package.nix
> @@ -0,0 +1,80 @@
> [...]
> +    zlib
> +  ] ++ lib.optionals stdenv.hostPlatform.isDarwin [ Foundation ];
> +
> +  prePatch = ''
> +    substituteInPlace cmake/sdl3-image.pc.in \
> +      --replace-fail '@CMAKE_INSTALL_LIBDIR@' 'lib' \
> +      --replace-fail '@CMAKE_INSTALL_INCLUDEDIR@' 'include'
> +  '';

The `lib.optional (finalAttrs.version == "3.2.0")` is unnecessary as it's unlikely that there will be two versions of this package in nixpkgs.

If you intend to stay at `3.2.0` then please use the upstream patch https://github.com/libsdl-org/SDL_image/pull/531 via `fetchpatch`. The current approach breaks with the split outputs since it assumes that libs and headers are installed under the same prefix.

Though, given that #383127 was just merged it's better to just upgrade to `3.2.4`.
