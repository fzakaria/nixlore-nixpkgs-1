From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] `buildPythonPackage` , `buildPythonApplication`: take `installCheck`-related attributes directly
Date: Tue, 09 Jul 2024 23:23:12 +0000
Message-ID: <324124.rc1671347607@nixpkgs.nixlore.dev>
In-Reply-To: <324124.patch.a15db40cf96a@nixpkgs.nixlore.dev>
References: <324124@nixpkgs.nixlore.dev> <324124.patch.a15db40cf96a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324124#discussion_r1671347607
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/mk-python-derivation.nix b/pkgs/development/interpreters/python/mk-python-derivation.nix
> @@ -312,15 +312,15 @@ let
> [...]
>        # Longer-term we should get rid of this and require
>        # users of this function to set the `installCheckPhase` or
>        # pass in a hook that sets it.
>        setuptoolsCheckHook
> -    ] ++ nativeCheckInputs;
> -    installCheckInputs = checkInputs;
> +    ] ++ nativeInstallCheckInputs;
> +    inherit installCheckInputs;

```suggestion

    inherit installCheckInputs;
```

A blank line makes this easier to not overlook.
