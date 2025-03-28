From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixfmt-tree: refactor impl to use `treefmt.withConfig`
Date: Fri, 28 Mar 2025 21:03:18 +0000
Message-ID: <391319.rc2019376273@nixpkgs.nixlore.dev>
In-Reply-To: <391319.rc2019248186@nixpkgs.nixlore.dev>
References: <391319@nixpkgs.nixlore.dev> <391319.rc2019248186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391319#discussion_r2019376273
X-GitHub-Login: MattSturgeon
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

I think that's reasonable.

I originally went down that route to match the old API, but since we're renaming the argument _anyway_, we could do something like:

- If `runtimePackages` is supplied, a deprecation warning is printed and all runtime inputs are replaced.
- If `runtimeInputs` is supplied, they are appended to `[ nixfmt-rfc-style ]`.

I'm unsure on `runtimeInputs` vs `extraRuntimeInputs`, though. Clarity vs verbosity, I guess.
