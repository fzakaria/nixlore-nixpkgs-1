From: "Rutherther" <Rutherther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dwl: 0.5 -> 0.6
Date: Mon, 29 Jul 2024 12:43:28 +0000
Message-ID: <330473.rc1695147389@nixpkgs.nixlore.dev>
In-Reply-To: <330473.rc1694763207@nixpkgs.nixlore.dev>
References: <330473@nixpkgs.nixlore.dev> <330473.rc1694763207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330473#discussion_r1695147389
X-GitHub-Login: Rutherther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dw/dwl/package.nix b/pkgs/by-name/dw/dwl/package.nix
> @@ -0,0 +1,125 @@
> [...]
> +    let
> +      configFile =
> +        if lib.isDerivation configDefH || builtins.isPath configDefH then
> +          configDefH
> +        else
> +          writeText "config.def.h" configDefH;
> +    in
> +    lib.optionalString withCustomConfigDefH "cp ${configFile} config.def.h";

It's not about relying on those scripts. It's about this: imagine you have a `config.h` in your repository. Then you fetch it by overriding `src` of dwl in nixpkgs, and set `configH`, expecting you will get the config you set in `configH`. But you won't, because it goes to `config.def.h` that is copied only if `config.h` doesn't exist.

I don't mind much if one or the other way is used. On the other hand it looks very good to me to either choose `configDefH` (or `configDefaultH` to be more clear) to override `config.def.h`, or `configH` to override `config.h`. How it is right now, called `configH`, but setting `config.def.h` is confusing to me, the same as `conf` setting `config.def.h` was confusing to me as well.
