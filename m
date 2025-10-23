From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] makeOverridablePythonPackage: simplify implementation and make compatible with `<pkg>.overrideAttrs`
Date: Thu, 23 Oct 2025 10:06:44 +0000
Message-ID: <267296.rc2454599462@nixpkgs.nixlore.dev>
In-Reply-To: <267296.rc2452289710@nixpkgs.nixlore.dev>
References: <267296@nixpkgs.nixlore.dev> <267296.rc2452289710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267296#discussion_r2454599462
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

The incompatibility seems tolerable, and we don't guarantee compatibility to arbitrary `<pkg>.overrideAttrs` overriding.

Let's do it.
