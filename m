From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] makeOverridablePythonPackage: simplify implementation and make compatible with `<pkg>.overrideAttrs`
Date: Wed, 10 Dec 2025 11:22:42 +0000
Message-ID: <267296.rc2606263576@nixpkgs.nixlore.dev>
In-Reply-To: <267296.rc2457536001@nixpkgs.nixlore.dev>
References: <267296@nixpkgs.nixlore.dev> <267296.rc2457536001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267296#discussion_r2606263576
X-GitHub-Login: ShamrockLee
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

Applied.
