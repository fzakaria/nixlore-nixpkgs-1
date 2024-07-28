From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.changefinder: drop nose dependency
Date: Sun, 28 Jul 2024 10:44:23 +0000
Message-ID: <330311.rc1694218712@nixpkgs.nixlore.dev>
In-Reply-To: <330311.patch.a0fe0bf949ae@nixpkgs.nixlore.dev>
References: <330311@nixpkgs.nixlore.dev> <330311.patch.a0fe0bf949ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330311#discussion_r1694218712
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/changefinder/default.nix b/pkgs/development/python-modules/changefinder/default.nix
> @@ -20,17 +20,22 @@ buildPythonPackage {
> [...]
> +
>    nativeBuildInputs = [
>      setuptools
>    ];
>  
>    propagatedBuildInputs = [
> -    nose # not actually required during runtime, but specified as required in `setup.py`
> +    pytestCheckHook

This should be in `nativeCheckInputs` instead.
