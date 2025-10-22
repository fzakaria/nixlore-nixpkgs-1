From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] makeOverridablePythonPackage: simplify implementation and make compatible with `<pkg>.overrideAttrs`
Date: Wed, 22 Oct 2025 14:03:11 +0000
Message-ID: <267296.rc2452218942@nixpkgs.nixlore.dev>
In-Reply-To: <267296.rc1412848874@nixpkgs.nixlore.dev>
References: <267296@nixpkgs.nixlore.dev> <267296.rc1412848874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267296#discussion_r2452218942
X-GitHub-Login: MattSturgeon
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

`.` and `or` have a higher precedence than function application, but not `?`. The parentheses around the predicate _are_ needed.
