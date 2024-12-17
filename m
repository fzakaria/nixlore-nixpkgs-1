From: "Shados" <Shados@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dmenu: fix build on `staging-next`
Date: Tue, 17 Dec 2024 07:51:18 +0000
Message-ID: <348884.rc1888044733@nixpkgs.nixlore.dev>
In-Reply-To: <348884.rc1802103386@nixpkgs.nixlore.dev>
References: <348884@nixpkgs.nixlore.dev> <348884.rc1802103386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348884#discussion_r1888044733
X-GitHub-Login: Shados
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

This change also breaks dmenu patches that introduce additional dependent libraries, as they usually just patch the libs into the `config.mk` directly. A better approach might be to just pass `X11INC`, `X11LIB`, and `FREETYPEINC` as `buildFlags`, no modification of `config.mk` required.
