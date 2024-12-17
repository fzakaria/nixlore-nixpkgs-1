From: "Shados" <Shados@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dmenu: fix build on `staging-next`
Date: Tue, 17 Dec 2024 17:34:38 +0000
Message-ID: <348884.rc1888944998@nixpkgs.nixlore.dev>
In-Reply-To: <348884.rc1802103386@nixpkgs.nixlore.dev>
References: <348884@nixpkgs.nixlore.dev> <348884.rc1802103386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348884#discussion_r1888944998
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

> Are any of these patches in `nixpkgs` so we could test them? Or they are all external? (I would like to stare at the example modifications as well)

I don't think any are in nixpkgs directly, but plenty are [listed on dmenu's page](https://tools.suckless.org/dmenu/patches/).
