From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.tsfresh: 0.20.3 -> 0.21.0
Date: Thu, 10 Jul 2025 12:02:31 +0000
Message-ID: <416446.rc2197528911@nixpkgs.nixlore.dev>
In-Reply-To: <416446.rc2182605494@nixpkgs.nixlore.dev>
References: <416446@nixpkgs.nixlore.dev> <416446.rc2182605494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416446#discussion_r2197528911
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tsfresh/default.nix b/pkgs/development/python-modules/tsfresh/default.nix
> @@ -47,6 +49,7 @@ buildPythonPackage rec {
>    ];
>  
>    dependencies = [
> +    setuptools

Hmm actually I can't import the package unless setuptools is added to the python environment:
```
> nix-shell -p 'python3.withPackages (p: [p.tsfresh])' -I nixpkgs=. --run python3
Python 3.13.4 (main, Jun  3 2025, 15:34:24) [GCC 14.3.0] on linux
Type "help", "copyright", "credits" or "license" for more information.
>>> import tsfresh
Traceback (most recent call last):
  File "<python-input-0>", line 1, in <module>
    import tsfresh
  File "/nix/store/lf4mlsp1k3iahmmclc7k29cxlrbx4fgv-python3-3.13.4-env/lib/python3.13/site-packages/tsfresh/__init__.py", line 12, in <module>
    import pkg_resources
ModuleNotFoundError: No module named 'pkg_resources'
>>> 
> nix-shell -p 'python3.withPackages (p: [p.tsfresh p.setuptools])' -I nixpkgs=. --run python3
Python 3.13.4 (main, Jun  3 2025, 15:34:24) [GCC 14.3.0] on linux
Type "help", "copyright", "credits" or "license" for more information.
>>> import tsfresh
>>>
```
It looks like it depends on it after all, though that is a bit odd
