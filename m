From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pythonRelaxBuildDepsHook: init
Date: Wed, 05 Mar 2025 02:17:30 +0000
Message-ID: <382125.rc1980569311@nixpkgs.nixlore.dev>
In-Reply-To: <382125.patch.ae996a9b3b6e@nixpkgs.nixlore.dev>
References: <382125@nixpkgs.nixlore.dev> <382125.patch.ae996a9b3b6e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382125#discussion_r1980569311
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/mk-python-derivation.nix b/pkgs/development/interpreters/python/mk-python-derivation.nix
> @@ -303,6 +305,14 @@ let
> [...]
>          ]
> +        ++ optionals relaxBuildDeps [
> +          (
> +            lib.throwIf
> +              (! finalAttrs.__structuredAttrs or false)
> +              "${finalAttrs.pname or finalAttrs.name}: pythonRelaxBuildDepsHook requires __structuredAttrs = true."
> +              pythonRelaxBuildDepsHook
> +          )

This is an improved version of my previous suggestion.

The use of  `lib.extendDerivtaion` makes the assertion more gentle and allows filtering out `pythonRelaxBuildDepsHook` from `nativeBuildInputs` during overriding when `__structuredAttrs = false` (e.g., to replace it with another hook). In addition, this version of suggestion utilizes the fact that the attribute `__structuredAttrs` will always be set by `stdenv.mkDerivation`, and is thus always available in `finalAttrs`. It also uses `getName finalAttrs` to get the package name in a unified way.

```suggestion
          (extendDerivation (
            !finalAttrs.__structuredAttrs
            -> throw "${getName finalAttrs}: pythonRelaxBuildDepsHook requires __structuredAttrs = true."
          ) { } pythonRelaxBuildDepsHook)
```
