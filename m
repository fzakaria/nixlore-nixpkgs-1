From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.meep: cleanup
Date: Tue, 27 May 2025 03:56:42 +0000
Message-ID: <411112.rc2108109168@nixpkgs.nixlore.dev>
In-Reply-To: <411112.patch.477c148ae724@nixpkgs.nixlore.dev>
References: <411112@nixpkgs.nixlore.dev> <411112.patch.477c148ae724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411112#discussion_r2108109168
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/meep/default.nix b/pkgs/development/python-modules/meep/default.nix
> @@ -89,6 +85,7 @@ buildPythonPackage rec {
>      ]
>      ++ lib.optionals (!pythonOlder "3.12") [

```suggestion
    ++ lib.optionals (pythonAtLeast "3.12") [
```
but this is actually not needed because distutils is `null` for Python < 3.12.
