From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] factor-lang: Restructure package for easier extension
Date: Fri, 16 Aug 2024 11:20:47 +0000
Message-ID: <287852.rc1719713027@nixpkgs.nixlore.dev>
In-Reply-To: <287852.rc1716966996@nixpkgs.nixlore.dev>
References: <287852@nixpkgs.nixlore.dev> <287852.rc1716966996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287852#discussion_r1719713027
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

> Although `appendToVar` tries to use arrays to achieve the same goal, it does not seem to work as intended.

What issues with `appendToVar` have you encountered? It seems to work in `nix-shell`:

```
nixpkgs_factor-lang on  HEAD (41a2dde) [$] 
❯ nix-shell --expr "(import ./. { }).hello.overrideAttrs { __structuredAttrs = true; }"
structuredAttrs is enabled
Using versionCheckHook

nixpkgs_factor-lang on  HEAD (41a2dde) [$] via ❄️  impure 
❯ echo "$__structuredAttrs"
1

nixpkgs_factor-lang on  HEAD (41a2dde) [$] via ❄️  impure 
❯ appendToVar foo hi

nixpkgs_factor-lang on  HEAD (41a2dde) [$] via ❄️  impure 
❯ declare -p foo
declare -a foo=([0]="hi")

nixpkgs_factor-lang on  HEAD (41a2dde) [$] via ❄️  impure 
❯ appendToVar foo Alice and Bob

nixpkgs_factor-lang on  HEAD (41a2dde) [$] via ❄️  impure 
❯ declare -p foo
declare -a foo=([0]="hi" [1]="Alice" [2]="and" [3]="Bob")
```

BTW, you may want to use _accumFlagsArray to harvest the flags collected by `appendToVar`.
