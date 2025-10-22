From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Enable `stdenv` customization through `(buildPython*.override { inherit stdenv; })`
Date: Wed, 22 Oct 2025 13:38:57 +0000
Message-ID: <271762.rc2452140142@nixpkgs.nixlore.dev>
In-Reply-To: <271762.patch.e05528c65f1c@nixpkgs.nixlore.dev>
References: <271762@nixpkgs.nixlore.dev> <271762.patch.e05528c65f1c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271762#discussion_r2452140142
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/python-packages-base.nix b/pkgs/development/interpreters/python/python-packages-base.nix
> @@ -43,21 +43,41 @@ let
>        override = lib.mirrorFunctionArgs f.override (fdrv: makeOverridablePythonPackage (f.override fdrv));
>      };
>  
> +  overrideStdenvCompat =
> +    f:
> +    lib.setFunctionArgs (
> +      args:
> +      if !(lib.isFunction args) && (args ? stdenv) then

It's unnecessary to check `!isFunction`, since `?` implies that:
```suggestion
      if args ? stdenv then
```

```
nix-repl> {} ? foo
false

nix-repl> (_: {}) ? foo
false

nix-repl> { foo = null; } ? foo
true
```
