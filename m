From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Enable `stdenv` customization through `(buildPython*.override { inherit stdenv; })`
Date: Wed, 22 Oct 2025 13:38:02 +0000
Message-ID: <271762.rc2452137214@nixpkgs.nixlore.dev>
In-Reply-To: <271762.patch.e05528c65f1c@nixpkgs.nixlore.dev>
References: <271762@nixpkgs.nixlore.dev> <271762.patch.e05528c65f1c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271762#discussion_r2452137214
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/python-packages-base.nix b/pkgs/development/interpreters/python/python-packages-base.nix
> @@ -43,21 +43,41 @@ let
> [...]
>      };
>  
> +  overrideStdenvCompat =
> +    f:
> +    lib.setFunctionArgs (
> +      args:
> +      if !(lib.isFunction args) && (args ? stdenv) then
> +        f.override { stdenv = args.stdenv; } args

I think this should warn (and eventually throw), but we'll have to migrate any in-tree usage first.

If you don't want this PR to do migration, then perhaps add a "TODO: warn" comment?

```suggestion
        # TODO: warn that `args ? stdenv` is deprecated (once in-tree usage is migrated)
        f.override { stdenv = args.stdenv; } args
```

Personally, I'd like this to become a `throw` as soon as possible, because that'll allow moving the deprecation into the `mk-python-derivation.nix` files where it can also benefit fixed-point args usage.
