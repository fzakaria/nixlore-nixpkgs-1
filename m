From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dmenu: fix build on `staging-next`
Date: Tue, 15 Oct 2024 22:52:12 +0000
Message-ID: <348884.rc1802103386@nixpkgs.nixlore.dev>
In-Reply-To: <348884.patch.3c083ef2ee3c@nixpkgs.nixlore.dev>
References: <348884@nixpkgs.nixlore.dev> <348884.patch.3c083ef2ee3c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348884#discussion_r1802103386
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/dmenu/default.nix b/pkgs/applications/misc/dmenu/default.nix
> @@ -28,11 +29,15 @@ stdenv.mkDerivation rec {
> [...]
> +    makeFlagsArray+=(
> +      PREFIX="$out"
> +      CC="$CC"
> +      # default config.mk hardcodes dependent libraries and include paths
> +      INCS="`$PKG_CONFIG --cflags fontconfig x11 xft xinerama`"
> +      LIBS="`$PKG_CONFIG --libs   fontconfig x11 xft xinerama`"
> +    )
>    '';

It might be possible to use a Nix `makeFlags` variable here with `PREFIX=$(out)`, `INCS=$(shell $PKG_CONFIG …)`, etc., though it’s possible that would require `__structuredAttrs` because of the spaces.
