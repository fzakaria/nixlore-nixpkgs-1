From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/76] python3.pkgs.pythonRuntimeDepsCheckHook: init
Date: Fri, 01 Dec 2023 15:54:20 +0000
Message-ID: <270457.rc1412287647@nixpkgs.nixlore.dev>
In-Reply-To: <270457.patch.4bd923eed767@nixpkgs.nixlore.dev>
References: <270457@nixpkgs.nixlore.dev> <270457.patch.4bd923eed767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270457#discussion_r1412287647
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sphinx-mdinclude/default.nix b/pkgs/development/python-modules/sphinx-mdinclude/default.nix
> @@ -19,13 +25,24 @@ buildPythonPackage rec {
> [...]
> -  nativeCheckInputs = [ pygments ];
> +  nativeCheckInputs = [
> +    pytestCheckHook
> +  ];
>  
>    meta = with lib; {
> -    homepage = "https://github.com/miyakogi/m2r";
> +    broken = true; # https://github.com/omnilib/sphinx-mdinclude/issues/22

```suggestion
    # does not support mistune 3.0 https://github.com/omnilib/sphinx-mdinclude/issues/22
    broken = true;
```
