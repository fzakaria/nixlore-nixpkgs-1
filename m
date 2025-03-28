From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixfmt-tree: refactor impl to use `treefmt.withConfig`
Date: Fri, 28 Mar 2025 21:43:16 +0000
Message-ID: <391319.rc2019452502@nixpkgs.nixlore.dev>
In-Reply-To: <391319.rc2019248186@nixpkgs.nixlore.dev>
References: <391319@nixpkgs.nixlore.dev> <391319.rc2019248186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391319#discussion_r2019452502
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixfmt-tree/package.nix b/pkgs/by-name/ni/nixfmt-tree/package.nix
> @@ -1,45 +1,63 @@
> [...]
> +        imports = lib.toList settings;
> +      }
> +    ];
> 
> +    runtimeInputs =
> +      lib.warnIfNot hasNixfmt
> +        "nixfmt-tree: you have supplied a `runtimeInputs` that does not contain a `nixfmt` package. Consider using `treefmt.withConfig` instead of overriding `nixfmt-tree`."
> +        runtimeInputs';

Actually, here's another idea that I prefer:

- Leave this as `runtimeInputs`
- Remove `nixfmt-rfc-style` from `runtimeInputs`. Instead, set `formatter.nixfmt.command = lib.getExe nixfmt-rfc-style` above.

That means people cannot get out of using nixfmt here (nor can they break it), which feels appropriate given the name. If people want to use treefmt without nixfmt, they can still use `pkgs.treefmt.withConfig`.
