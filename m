From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] factor-lang: Restructure package for easier extension
Date: Fri, 16 Aug 2024 11:12:32 +0000
Message-ID: <287852.rc1719705117@nixpkgs.nixlore.dev>
In-Reply-To: <287852.rc1716966996@nixpkgs.nixlore.dev>
References: <287852@nixpkgs.nixlore.dev> <287852.rc1716966996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287852#discussion_r1719705117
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

I had thought that `appendToVar` only works on string-like Bash variables. Considering that, it might be a matter of design choices.

-   If you want to enable users to specify `makeWrapperArgs` as an attribute even when `__structuredAttrs` is not enabled, and you don't plan to give that non-structured derivation a way to add command-line arguments containing spaces, `appendToVar` is the right way to go.
-   If you want to enable only the structured derivation to specify `makeWrapperArgs` and allow non-structured derivation to specify command-line arguments containing spaces, we could use `makeWrapperArgs+=()`.

As #318614 is merged, the first is the way forward. If it works, let's use `appendToVar` instead.
