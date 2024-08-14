From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] factor-lang: Restructure package for easier extension
Date: Wed, 14 Aug 2024 13:49:28 +0000
Message-ID: <287852.rc1716966996@nixpkgs.nixlore.dev>
In-Reply-To: <287852.patch.ba8b6022112a@nixpkgs.nixlore.dev>
References: <287852@nixpkgs.nixlore.dev> <287852.patch.ba8b6022112a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287852#discussion_r1716966996
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/factor-lang/mk-factor-application.nix b/pkgs/development/compilers/factor-lang/mk-factor-application.nix
> @@ -0,0 +1,128 @@
> [...]
> +        ''
> +        + (lib.optionalString finalAttrs.enableUI ''
> +          # Set Gdk pixbuf loaders file to the one from the build dependencies here
> +          unset GDK_PIXBUF_MODULE_FILE
> +          # Defined in gdk-pixbuf setup hook
> +          findGdkPixbufLoaders "${librsvg}"
> +          appendToVar wrapperArgs --set GDK_PIXBUF_MODULE_FILE "$GDK_PIXBUF_MODULE_FILE"
> +          appendToVar wrapperArgs --prefix LD_LIBRARY_PATH : /run/opengl-driver/lib

It's more often named `makeWrapperArgs`. Making it a Bash array helps preserve command-line arguments containing spaces.

```suggestion
          makeWrapperArgs+=(--set GDK_PIXBUF_MODULE_FILE "$GDK_PIXBUF_MODULE_FILE")
          makeWrapperArgs+=(--prefix LD_LIBRARY_PATH : /run/opengl-driver/lib)
```
