From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] makeOverridablePythonPackage: simplify implementation and make compatible with `<pkg>.overrideAttrs`
Date: Wed, 22 Oct 2025 14:19:01 +0000
Message-ID: <267296.rc2452271643@nixpkgs.nixlore.dev>
In-Reply-To: <267296.patch.ca6c0900829c@nixpkgs.nixlore.dev>
References: <267296@nixpkgs.nixlore.dev> <267296.patch.ca6c0900829c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267296#discussion_r2452271643
X-GitHub-Login: MattSturgeon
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

Slightly off topic and entirely out-of-scope:

`overrideAttrs` supports being called with:
1. `attrs`
2. `(prev: attrs)`
3. `(final: prev: attrs)`

At some point, it'd be nice if `overridePythonAttrs` also supported the third style (overlay-style extension function), currently it only supports the first two.

I assume it'd be possible to encapsulate that within `overrideWith`? In another PR, of course.
