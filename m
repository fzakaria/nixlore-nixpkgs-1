From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Enable `stdenv` customization through `(buildPython*.override { inherit stdenv; })`
Date: Wed, 22 Oct 2025 21:33:48 +0000
Message-ID: <271762.rc2453404757@nixpkgs.nixlore.dev>
In-Reply-To: <271762.rc2453304493@nixpkgs.nixlore.dev>
References: <271762@nixpkgs.nixlore.dev> <271762.rc2453304493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271762#discussion_r2453404757
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/python-packages-base.nix b/pkgs/development/interpreters/python/python-packages-base.nix
> @@ -45,21 +45,42 @@ let
> [...]
>  
> +  overrideStdenvCompat =
> +    f:
> +    lib.setFunctionArgs (
> +      args:
> +      if args ? stdenv then
> +        # TODO: warn that `args ? stdenv` is deprecated (once in-tree usage is migrated)
> +        f.override { stdenv = args.stdenv; } args

Cool!

A quick grep with

```bash
find -type f -name "*.nix" \
  -exec grep -q buildPython {} \; \
  -exec grep -q "stdenv =" {} \; \
  -print
```

shows 14 relevant results.

It should be an easy tree-wide migration.
