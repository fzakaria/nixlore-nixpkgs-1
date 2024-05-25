From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildMavenPackage: Add `overrideMavenAttrs` function and `buildOffline` documentation
Date: Sat, 25 May 2024 09:53:59 +0000
Message-ID: <313152.rc1614521488@nixpkgs.nixlore.dev>
In-Reply-To: <313152.r2078874103@nixpkgs.nixlore.dev>
References: <313152@nixpkgs.nixlore.dev> <313152.r2078874103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313152#discussion_r1614521488
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/apache-maven/default.nix b/pkgs/development/tools/build-managers/apache-maven/default.nix
> @@ -35,9 +35,28 @@ stdenvNoCC.mkDerivation (finalAttrs: {
> [...]
> +          (ff // {
> +            overrideMavenAttrs = newArgs: makeOverridableMavenPackage f (overrideWith newArgs);
> +          })
> +        else if builtins.isFunction ff then {
> +          overrideMavenAttrs = newArgs: makeOverridableMavenPackage f (overrideWith newArgs);
> +          __functor = self: ff;
> +        }
> +        else ff;

```suggestion
        (ff // {
          overrideMavenAttrs = newArgs: makeOverridableMavenPackage f (overrideWith newArgs);
        });
```

This can never be anything but a derivation, see build-package.nix, which returns the output of `mkDerivation`. Likely the conditional is a cargo-cult from previous ways of doing things.
