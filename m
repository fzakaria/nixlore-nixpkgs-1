From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] makeOverridablePythonPackage: simplify implementation and make compatible with `<pkg>.overrideAttrs`
Date: Thu, 23 Oct 2025 21:51:29 +0000
Message-ID: <267296.rc2457528812@nixpkgs.nixlore.dev>
In-Reply-To: <267296.patch.ca6c0900829c@nixpkgs.nixlore.dev>
References: <267296@nixpkgs.nixlore.dev> <267296.patch.ca6c0900829c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267296#discussion_r2457528812
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/python-packages-base.nix b/pkgs/development/interpreters/python/python-packages-base.nix
> @@ -14,27 +14,24 @@ let
> [...]
> +      if lib.isAttrs result then
>          result
> -      else if builtins.isFunction result then
> -        {
> +        // {
>            overridePythonAttrs = newArgs: makeOverridablePythonPackage f (overrideWith newArgs);
> -          __functor = self: result;
> +          overrideAttrs = newArgs': overrideResult (drv: drv.overrideAttrs newArgs');

Nit: this doesn't need to be "prime":

```suggestion
          overrideAttrs = newArgs: overrideResult (drv: drv.overrideAttrs newArgs);
```
