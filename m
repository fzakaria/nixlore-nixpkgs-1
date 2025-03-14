From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.tappy: 3.1 -> 3.2.1
Date: Fri, 14 Mar 2025 07:55:53 +0000
Message-ID: <386142.rc1995044963@nixpkgs.nixlore.dev>
In-Reply-To: <386142.patch.b7799f56942d@nixpkgs.nixlore.dev>
References: <386142@nixpkgs.nixlore.dev> <386142.patch.b7799f56942d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386142#discussion_r1995044963
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tappy/default.nix b/pkgs/development/python-modules/tappy/default.nix
> @@ -3,26 +3,27 @@
> [...]
> -  setuptools,
> +  hatchling,
>    pyyaml,
>    more-itertools,
>    pytestCheckHook,
>  }:
>  
>  buildPythonPackage rec {

```suggestion
let
  version = "3.2.1"
in
buildPythonPackage {
```

`rec` expression is a anti-pattern and should be avoid, refers to [best practices](https://nix.dev/guides/best-practices.html#recursive-attribute-set-rec) (https://github.com/NixOS/nixpkgs/issues/315337)
