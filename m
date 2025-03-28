From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixfmt-tree: refactor impl to use `treefmt.withConfig`
Date: Fri, 28 Mar 2025 19:46:15 +0000
Message-ID: <391319.rc2019248186@nixpkgs.nixlore.dev>
In-Reply-To: <391319.patch.a1bf64c7a50c@nixpkgs.nixlore.dev>
References: <391319@nixpkgs.nixlore.dev> <391319.patch.a1bf64c7a50c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391319#discussion_r2019248186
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

This smells a bit odd to me. I'd prefer to not give people this footgun. Idea: do not give people a `runtimeInputs`, give them an `extraRuntimeInputs` option. This will make it clear that there's a runtime input already baked into this tool.

Folks who need more flexibility have the `pkgs.treefmt.withConfig` you already created.
