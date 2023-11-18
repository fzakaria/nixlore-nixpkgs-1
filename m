From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python/hooks: restore catchConflictHook for python<3.10
Date: Sat, 18 Nov 2023 01:56:44 +0000
Message-ID: <267669.rc1398032946@nixpkgs.nixlore.dev>
In-Reply-To: <267669.patch.f292ef4958bf@nixpkgs.nixlore.dev>
References: <267669@nixpkgs.nixlore.dev> <267669.patch.f292ef4958bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267669#discussion_r1398032946
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/hooks/default.nix b/pkgs/development/interpreters/python/hooks/default.nix
> @@ -107,8 +107,11 @@ in {
> [...]
> -        inherit pythonInterpreter pythonSitePackages;
> -        catchConflicts=../catch_conflicts/catch_conflicts.py;
> +        inherit pythonInterpreter pythonSitePackages setuptools;
> +        catchConflicts = if lib.versionAtLeast python.version "3.10" then
> +          ../catch_conflicts/catch_conflicts.py
> +        else
> +          ../catch_conflicts/catch_conflicts_py2.py;
>        };

```suggestion
      } // lib.optionalAttrs (lib.versionAtLeast python.version "3.10") {
        inherit setuptools;
      }
```
something like this
