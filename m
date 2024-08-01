From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildDotnetModule: add `finalAttrs` support
Date: Thu, 01 Aug 2024 01:34:30 +0000
Message-ID: <331398.rc1699277302@nixpkgs.nixlore.dev>
In-Reply-To: <331398.rc1699256436@nixpkgs.nixlore.dev>
References: <331398@nixpkgs.nixlore.dev> <331398.rc1699256436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331398#discussion_r1699277302
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dotnet/build-dotnet-module/default.nix b/pkgs/build-support/dotnet/build-dotnet-module/default.nix
> @@ -13,210 +13,221 @@
> [...]
> -})
> +  fnOrAttrs:
> +    stdenvNoCC.mkDerivation (finalAttrs:
> +      let
> +        _args =
> +          if builtins.isFunction fnOrAttrs
> +          then fnOrAttrs finalAttrs
> +          else fnOrAttrs;

That's what I thought you meant.  I was just double-checking because I think it really is only that one attr, and everything else makes it to stdenv (currently, but probably shouldn't).

I _think_ `_args // finalAttrs` should be fine, and it feels more intuitive that way.  I've been looking for anything similar in other language infrastructure, but no luck so far.  Python just has:

```
  # Derivations built with `buildPythonPackage` can already be overridden with `override`, `overrideAttrs`, and `overrideDerivation`.
  # This function introduces `overridePythonAttrs` and it overrides the call to `buildPythonPackage`.
  makeOverridablePythonPackage = f: lib.mirrorFunctionArgs f (origArgs:
```

But overriding (`overrideDotnetAttrs`?) is a whole other can of worms.
