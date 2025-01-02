From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dprint-plugins: init
Date: Thu, 02 Jan 2025 05:11:34 +0000
Message-ID: <369415.rc1900544465@nixpkgs.nixlore.dev>
In-Reply-To: <369415.rc1900497281@nixpkgs.nixlore.dev>
References: <369415@nixpkgs.nixlore.dev> <369415.rc1900497281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369415#discussion_r1900544465
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dp/dprint/plugins/default.nix b/pkgs/by-name/dp/dprint/plugins/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +      description,
> +      initConfig,
> +      updateUrl,
> +    }:
> +    fetchurl {
> +      inherit hash url;
> +      name = "${pname}-${version}.wasm";
> +      meta.description = description;

> Then, ideally won't we need to build the wasm binaries from source?

Initially, I had the same question. However, as far as I know, at least for security reasons, the dprint CLI restricts behaviors for wasm plugins. This is a point that I prefer when selecting dprint WASM plugins for formatting.

https://github.com/dprint/dprint/blob/14eb074e9baf8d0533f04ad954e17a5a375e6385/crates/dprint/src/commands/formatting.rs#L2019


> as of now, all the official plugin repos have mit license (even g-plane/*), so I added it as a default argument.

Sure. Bye the way, dprint project respects plugins license. I agree for that plugins may depend on the upstream crate license.

`dprint license`
https://github.com/dprint/dprint/blob/14eb074e9baf8d0533f04ad954e17a5a375e6385/docs/wasm-plugin-development.md?plain=1#L142

And I know a third-party plugin which choose another license of MIT https://github.com/RubixDev/dprint-plugin-stylua/blob/017360e78861dbef4d5c14087660525f9adc9f1a/LICENSE
