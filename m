From: "spacefrogg" <spacefrogg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] factor-lang: Restructure package for easier extension
Date: Fri, 16 Aug 2024 08:01:23 +0000
Message-ID: <287852.rc1719501088@nixpkgs.nixlore.dev>
In-Reply-To: <287852.rc1716966996@nixpkgs.nixlore.dev>
References: <287852@nixpkgs.nixlore.dev> <287852.rc1716966996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287852#discussion_r1719501088
X-GitHub-Login: spacefrogg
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

~~Your suggestion was my initial implementation. A previous reviewer suggested the (newer?) approach to use `appendToVar`. Looking into its definition in [`pkgs/stdenv/generic/setup.sh`](https://github.com/NixOS/nixpkgs/blob/b1d8131eaf3251933e8aa03b5de718451b9e94bc/pkgs/stdenv/generic/setup.sh#L355), it also uses arrays if applicable. So `appendToVar` should be properly preserving command-line arguments as well.~~

You are right, although `appendToVar` tries to use arrays to achieve the same goal, it does not seem to work as intended. Using compound assignment is the proper way to go.
