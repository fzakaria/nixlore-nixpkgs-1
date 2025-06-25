From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] winterreise: init at 2.1
Date: Wed, 25 Jun 2025 05:05:28 +0000
Message-ID: <419741.rc2165782163@nixpkgs.nixlore.dev>
In-Reply-To: <419741.patch.7b7539257072@nixpkgs.nixlore.dev>
References: <419741@nixpkgs.nixlore.dev> <419741.patch.7b7539257072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419741#discussion_r2165782163
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wi/winterreise/package.nix b/pkgs/by-name/wi/winterreise/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +  fetchFromGitHub,
> +  rustPlatform,
> +  pkgs,
> +} :
> +rustPlatform.buildRustPackage (finalAttrs: {
> +  pname = "winterreise";
> +  version = "2.0";
> +  depsBuildBuild = with pkgs; [ pkg-config python314 gcc glibc glib gdk-pixbuf cairo pango atk gtk3 zlib zlib.dev xorg.xcbutil xorg.libXmu xorg.xcbutilwm xorg.libxcb ];

```suggestion
  buildInputs = [
    glib
    gdk-pixbuf
    cairo
    pango
    atk 
    gtk3 
    zlib 
    xcbutil 
    libXmu 
    xcbutilwm 
    libxcb
  ];
  nativeBuildInputs = [
    pkg-config 
    python314
  ];
```

Oof, a lot to unpack with this one: 
- do not use `pkgs` in a recipe, just put all those fellas in the top args (and X11 libs are put in the top level as well, no need to prefix them with `xorg`)
- do not put all inputs together: executables belong in `nativeBuildInputs`, libraries and C headers — to `buildInputs` (have you actually read `pkgs/README.md` and the Nixpkgs manual?). are there some more executables among those? put them in `nativeBuildInputs`
- do not add GCC and GlibC into inputs, they are already present in `stdenv` (`buildRustPackage` is merely a wrapper for `stdenv`)
- `[zlib zlib.dev]` is redundant, `stdenv` already brings in `.dev` output
