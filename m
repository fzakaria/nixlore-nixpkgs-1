From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] makeOverridablePythonPackage: simplify implementation and make compatible with `<pkg>.overrideAttrs`
Date: Sat, 02 Dec 2023 20:53:42 +0000
Message-ID: <267296.rc1412872092@nixpkgs.nixlore.dev>
In-Reply-To: <267296.rc1412848874@nixpkgs.nixlore.dev>
References: <267296@nixpkgs.nixlore.dev> <267296.rc1412848874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267296#discussion_r1412872092
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/python-packages-base.nix b/pkgs/development/interpreters/python/python-packages-base.nix
> @@ -30,13 +33,17 @@ let
> [...]
> -      if builtins.isAttrs result then result
> -      else if builtins.isFunction result then {
> -        inherit overridePythonAttrs;
> -        __functor = self: result;
> -      }
> -      else result);
> +    if builtins.isAttrs result then result
> +      // lib.optionalAttrs (result ? overrideAttrs) { overrideAttrs = fdrv: overrideResult (drv: drv.overrideAttrs fdrv); }

I don't quite get it.

`result?overrideAttrs` would be true only when `result` is an attribute. Maybe it would be more readable this way:

```nix
if builtins.isAttrs result then
  result // lib.optionalAttrs (result?overrideAttrs) {
    overrideAttrs =...;
  }
else if ...
```

If you are talking about the let-in construct above the if-then-else construct, it surely doesn't need parenthesis.

```
nix-repl> let in if 2 + 2 == 5 then "y" else "n"
"n"
```
