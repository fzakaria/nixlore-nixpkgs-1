From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] `buildPythonPackage` , `buildPythonApplication`: take `installCheck`-related attributes directly
Date: Tue, 09 Jul 2024 23:25:51 +0000
Message-ID: <324124.rc1671349174@nixpkgs.nixlore.dev>
In-Reply-To: <324124@nixpkgs.nixlore.dev>
References: <324124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324124#discussion_r1671349174
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/python2/mk-python-derivation.nix b/pkgs/development/interpreters/python/python2/mk-python-derivation.nix
> @@ -209,15 +209,15 @@ let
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
