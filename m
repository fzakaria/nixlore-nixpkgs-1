From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.pytest-examples: 0.0.10 -> 0.0.12
Date: Thu, 04 Jul 2024 21:40:00 +0000
Message-ID: <324548.rc1666075415@nixpkgs.nixlore.dev>
In-Reply-To: <324548.patch.b0df19c067d1@nixpkgs.nixlore.dev>
References: <324548@nixpkgs.nixlore.dev> <324548.patch.b0df19c067d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324548#discussion_r1666075415
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-examples/default.nix b/pkgs/development/python-modules/pytest-examples/default.nix
> @@ -14,61 +13,47 @@
> [...]
> -    })
> -  ];
> -
>    postPatch = ''
>      # ruff binary is used directly, the ruff Python package is not needed
>      substituteInPlace pytest_examples/lint.py \
> -      --replace "'ruff'" "'${ruff}/bin/ruff'"
> +      --replace "'ruff'" "'${lib.getExe ruff}'"

```suggestion
      --replace-fail "'ruff'" "'${lib.getExe ruff}'"
```
