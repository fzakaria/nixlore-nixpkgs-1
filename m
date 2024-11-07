From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.setuptools: fix setuptools for python39
Date: Thu, 07 Nov 2024 15:54:43 +0000
Message-ID: <354248.rc1832926277@nixpkgs.nixlore.dev>
In-Reply-To: <354248.patch.a30431418a17@nixpkgs.nixlore.dev>
References: <354248@nixpkgs.nixlore.dev> <354248.patch.a30431418a17@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354248#discussion_r1832926277
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/setuptools/default.nix b/pkgs/development/python-modules/setuptools/default.nix
> @@ -20,9 +20,13 @@ buildPythonPackage rec {
> [...]
> -  patches = [
> -    ./tag-date.patch
> -  ];
> +  patches =
> +    [
> +      ./tag-date.patch
> +    ]
> +    ++ lib.optionals python.isPy39 [

```suggestion
    ++ lib.optionals (pythonOlder "3.10") [
```
