From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dwl: 0.5 -> 0.6
Date: Mon, 29 Jul 2024 12:26:30 +0000
Message-ID: <330473.rc1695124768@nixpkgs.nixlore.dev>
In-Reply-To: <330473.rc1694763207@nixpkgs.nixlore.dev>
References: <330473@nixpkgs.nixlore.dev> <330473.rc1694763207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330473#discussion_r1695124768
X-GitHub-Login: AndersonTorres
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

I am not understanding you here.
I have changed the `conf` argument to the more descriptive `configDefH` (now configH).
Your suggestion is then to move this configuration directly at `config.h`, instead of relying on the upstream build scripts that will move `config.def.h`? Well, it looks OK to me.
