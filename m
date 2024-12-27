From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.pgpy: fix build
Date: Fri, 27 Dec 2024 09:09:16 +0000
Message-ID: <368110.rc1898379807@nixpkgs.nixlore.dev>
In-Reply-To: <368110.patch.777b711efc19@nixpkgs.nixlore.dev>
References: <368110@nixpkgs.nixlore.dev> <368110.patch.777b711efc19@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368110#discussion_r1898379807
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pgpy/default.nix b/pkgs/development/python-modules/pgpy/default.nix
> @@ -24,24 +25,34 @@ buildPythonPackage rec {
> [...]
> -    cryptography
> -  ];
> +  dependencies =
> +    [
> +      pyasn1
> +      cryptography
> +    ]
> +    ++ lib.optionals (!pythonOlder "3.13") [

```suggestion
```
