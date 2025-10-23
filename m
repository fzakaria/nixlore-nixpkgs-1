From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] makeOverridablePythonPackage: simplify implementation and make compatible with `<pkg>.overrideAttrs`
Date: Thu, 23 Oct 2025 07:59:39 +0000
Message-ID: <267296.rc2454261826@nixpkgs.nixlore.dev>
In-Reply-To: <267296.rc2452271643@nixpkgs.nixlore.dev>
References: <267296@nixpkgs.nixlore.dev> <267296.rc2452271643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267296#discussion_r2454261826
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/python-packages-base.nix b/pkgs/development/interpreters/python/python-packages-base.nix
> @@ -14,26 +14,40 @@ let
> [...]
> +              inherit overridePythonAttrs;
>              };
>            }) (_: origArgs)
>          );
>          result = f args;
> -        overrideWith = newArgs: args // (if pkgs.lib.isFunction newArgs then newArgs args else newArgs);
> +
> +        overrideWith = newArgs: args // lib.toFunction newArgs args;

It can be done in `overrideWith`, but I don't feel like letting `overridePythonAttrs` take fixed-point arguments.
1. `overridePythonAttrs` is a custom overrider and `buildPythonPackage` argument mapping contains a lot of historical burden (e.g., `checkPhase` -> `installCheckPhase`). I'm leaning toward deprecating `buildPythonPackage` after fixing the `finalAttrs` reference for `<pkg>.overrideAttrs` and fixed-point arguments.
2. We need to subtract the `stdenv` argument as implemented in #271762, and supporting fixed-point arguments make it much more challenging (if not impossible to implement).
