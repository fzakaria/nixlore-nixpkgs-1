From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] makeOverridablePythonPackage: simplify implementation and make compatible with `<pkg>.overrideAttrs`
Date: Thu, 23 Oct 2025 09:48:27 +0000
Message-ID: <267296.rc2454550802@nixpkgs.nixlore.dev>
In-Reply-To: <267296.rc2452289710@nixpkgs.nixlore.dev>
References: <267296@nixpkgs.nixlore.dev> <267296.rc2452289710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267296#discussion_r2454550802
X-GitHub-Login: ShamrockLee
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

Just realize that `makeOverridablePythonAttrs` is not exposed to the public, which seems like a good news for refactoring.

I dropped the result-as-functor condition to simplify it a bit.
