From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mate.libmateweather: build against libsoup_3
Date: Tue, 15 Apr 2025 10:59:35 +0000
Message-ID: <398828.rc2044259196@nixpkgs.nixlore.dev>
In-Reply-To: <398828.rc2044232169@nixpkgs.nixlore.dev>
References: <398828@nixpkgs.nixlore.dev> <398828.rc2044232169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398828#discussion_r2044259196
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/mate/libmateweather/default.nix b/pkgs/desktops/mate/libmateweather/default.nix
> @@ -22,17 +24,24 @@ stdenv.mkDerivation rec {
> [...]
>  
> -  strictDeps = true;
> +  patches = [
> +    # https://github.com/mate-desktop/libmateweather/pull/133
> +    ./libsoup_3_support.patch
> +  ];
> +
> +  strictDeps = false;

```
./configure: line 15597: MATE_COMPILE_WARNINGS: command not found
checking for gtk+-3.0 >= 3.22.0... yes
checking for libxml-2.0 >= 2.6.0... no
configure: error: Package requirements (libxml-2.0 >= 2.6.0) were not met:

No package 'libxml-2.0' found

Consider adjusting the PKG_CONFIG_PATH environment variable if you
installed software in a non-standard prefix.

Alternatively, you may set the environment variables LIBXML_CFLAGS
and LIBXML_LIBS to avoid the need to call pkg-config.
See the pkg-config man page for more details.
```

That's easy, try adding libxml2 to buildInputs
