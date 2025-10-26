From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] makeOverridablePythonPackage: simplify implementation and make compatible with `<pkg>.overrideAttrs`
Date: Sun, 26 Oct 2025 07:27:03 +0000
Message-ID: <267296.rc2463234027@nixpkgs.nixlore.dev>
In-Reply-To: <267296.rc2457536001@nixpkgs.nixlore.dev>
References: <267296@nixpkgs.nixlore.dev> <267296.rc2457536001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267296#discussion_r2463234027
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/python-packages-base.nix b/pkgs/development/interpreters/python/python-packages-base.nix
> @@ -14,27 +14,24 @@ let
> [...]
> -          }) (_: origArgs)
> -        );
> -        result = f args;
> -        overrideWith = newArgs: args // (if pkgs.lib.isFunction newArgs then newArgs args else newArgs);
> +        result = f origArgs;
> +        overrideWith = newArgs: origArgs // lib.toFunction newArgs origArgs;
> +        # Change the result of the function call by applying `transform` to it
> +        overrideResult = transform: makeOverridablePythonPackage (args: transform (f args)) origArgs;

Playing around with this locally, I actually find it more readable when we _inline_ these functions as:
```nix
{
  overridePythonAttrs =
    newArgs: makeOverridablePythonPackage f (origArgs // lib.toFunction newArgs origArgs);
  overrideAttrs =
    newArgs: makeOverridablePythonPackage (args: (f args).overrideAttrs newArgs) origArgs;
}
```

I also tried generalizing the concept of wrapping a result with `makeOverridablePythonPackage`:
```nix
let
  result = f origArgs;
  wrap =
    {
      apply ? f,
      args ? origArgs,
    }:
    makeOverridablePythonPackage apply args;
in
result
// {
  overridePythonAttrs =
    newArgs:
    wrap {
      args = origArgs // lib.toFunction newArgs origArgs;
    };
  overrideAttrs =
    newArgs:
    wrap {
      apply = args: (f args).overrideAttrs newArgs;
    };
}
```
but I think the inline approach is simpler.
