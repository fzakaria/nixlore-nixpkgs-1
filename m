From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Enable `stdenv` customization through `(buildPython*.override { inherit stdenv; })`
Date: Wed, 22 Oct 2025 20:41:29 +0000
Message-ID: <271762.rc2453304493@nixpkgs.nixlore.dev>
In-Reply-To: <271762.patch.e05528c65f1c@nixpkgs.nixlore.dev>
References: <271762@nixpkgs.nixlore.dev> <271762.patch.e05528c65f1c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271762#discussion_r2453304493
X-GitHub-Login: MattSturgeon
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

Could we we optimistically add the warning now, predicated on 25.11 being the [oldest supported release](https://github.com/NixOS/nixpkgs/blame/50a0b8b57a29f56174ee796b37606595f59bb5b4/lib/trivial.nix#L430-L432)? That predicate will become true once 25.05 is marked "unmaintained", i.e. a few weeks/months after 25.11 is released and the 26.05 unstable cycle starts.

It should be safe to assume that all in-tree usage will be migrated by the time 25.11 becomes the oldest supported release. That way we don't have to _remember_ to come back and add the warning.


```suggestion
        lib.warnIf (lib.oldestSupportedReleaseIsAtLeast 2511) ''
          Passing `stdenv` directly to `buildPythonPackage` or `buildPythonApplication` is deprecated. You should use their `.override` function instead, e.g:
            buildPythonPackage.override { stdenv = customStdenv; } { }
        '' (f.override { stdenv = args.stdenv; } args)
```
