From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] makeOverridablePythonPackage: simplify implementation and make compatible with `<pkg>.overrideAttrs`
Date: Wed, 22 Oct 2025 14:23:52 +0000
Message-ID: <267296.rc2452289710@nixpkgs.nixlore.dev>
In-Reply-To: <267296.patch.ca6c0900829c@nixpkgs.nixlore.dev>
References: <267296@nixpkgs.nixlore.dev> <267296.patch.ca6c0900829c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267296#discussion_r2452289710
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/python-packages-base.nix b/pkgs/development/interpreters/python/python-packages-base.nix
> @@ -14,26 +14,40 @@ let
> [...]
> +        # Change the result of the function call by applying g to it
> +        overrideResult = g: makeOverridablePythonPackage (mirrorArgs (args: g (f args))) origArgs;
>        in
>        if builtins.isAttrs result then
>          result
> +        // lib.optionalAttrs (result ? overrideAttrs) {
> +          overrideAttrs = fdrv: overrideResult (drv: drv.overrideAttrs fdrv);
> +        }

Now that we ensure `overrideAttrs` returns an override result wrapped with `makeOverridablePythonPackage`, I think we can remove the `args = lib.fix (lib.extends)` above and simply do:

```nix
result
// {
  inherit overridePythonAttrs;
}
```

...like we do in the `isFunction result` case.

That'd be a little cleaner, as we wouldn't be passing `passthru.overridePythonAttrs` through to `mkDerivation` and I think `makeOverridablePythonPackage` would be easier to understand without the `args = fix (extend)` construct.

Arguably it's a breaking change for anyone who thinks they can access `passthru.overridePythonAttrs` explicitly, or `attrs.passthru.overridePythonAttrs` in an override. But frankly no one should be doing that. If we wanted to deprecate that "nicely" we could always do `passthru.overridePythonAttrs = throw`, which would be shadowed by the `// { inherit overridePythonAttrs; }` here, but would catch anyone doing the above unsupported things.
