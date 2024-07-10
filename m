From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] python312Packages.nose: fix build
Date: Wed, 10 Jul 2024 10:57:29 +0000
Message-ID: <325968.rc1672062037@nixpkgs.nixlore.dev>
In-Reply-To: <325968.patch.f5a03f4035da@nixpkgs.nixlore.dev>
References: <325968@nixpkgs.nixlore.dev> <325968.patch.f5a03f4035da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325968#discussion_r1672062037
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nose/default.nix b/pkgs/development/python-modules/nose/default.nix
> @@ -31,8 +32,9 @@ buildPythonPackage rec {
>        --replace "from setuptools.command.build_py import Mixin2to3" "from distutils.util import Mixin2to3"
>    '';
>  
> -  preBuild = lib.optionalString (isPy3k) ''
> -    ${python.pythonOnBuildForHost}/bin/2to3 -wn nose functional_tests unit_tests
> +  # 2to3 is removed from Python 3.13, so always use Python 3.12 2to3 for now.
> +  preBuild = lib.optionalString isPy3k ''
> +    ${python312.pythonOnBuildForHost}/bin/2to3 -wn nose functional_tests unit_tests

I guess when 3.12 leaves Nixpkgs we’ll have to do one of:

* package `2to3` independently of the Python interpreter;
* run it once over the `nose` code and just vendor the results; or
* remove `nose`?
