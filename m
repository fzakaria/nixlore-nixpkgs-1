From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fix cross build for various python packages
Date: Tue, 31 Dec 2024 12:55:14 +0000
Message-ID: <369631.rc1900100923@nixpkgs.nixlore.dev>
In-Reply-To: <369631.patch.e71af63875c8@nixpkgs.nixlore.dev>
References: <369631@nixpkgs.nixlore.dev> <369631.patch.e71af63875c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369631#discussion_r1900100923
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/contourpy/default.nix b/pkgs/development/python-modules/contourpy/default.nix
> @@ -73,6 +74,12 @@ let
>  
>      pythonImportsCheck = [ "contourpy" ];
>  
> +    # remove references to buildPackages.python3, which is not allowed for cross builds.
> +    fixupPhase = ''
> +      rm $out/${python3.sitePackages}/contourpy/util/_build_config.py
> +      rm $out/${python3.sitePackages}/contourpy/util/__pycache__/_build_config.*
> +    '';

When building on Python 3.13 no build config exists at that place.

```
Running phase: fixupPhase
rm: cannot remove '/nix/store/540x32gqy4in91nc0jbnbyazjbif3si0-python3.13-contourpy-1.3.0/lib/python3.12/site-packages/contourpy/util/_build_config.py': No such file or directory
```
