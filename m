From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.pytest-examples: 0.0.10 -> 0.0.12
Date: Thu, 04 Jul 2024 13:56:21 +0000
Message-ID: <324548.rc1665750901@nixpkgs.nixlore.dev>
In-Reply-To: <324548.patch.b0df19c067d1@nixpkgs.nixlore.dev>
References: <324548@nixpkgs.nixlore.dev> <324548.patch.b0df19c067d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324548#discussion_r1665750901
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-examples/default.nix b/pkgs/development/python-modules/pytest-examples/default.nix
> @@ -14,29 +13,18 @@
> [...]
> -      url = "https://github.com/pydantic/pytest-examples/commit/3bef5d644fe3fdb076270833768e4c6df9148530.patch";
> -      hash = "sha256-pf+WKzZNqgjbJiblMMLHWk23kjg4W9nm+KBmC8rG8Lw=";
> -    })
> -  ];
> -
>    postPatch = ''
>      # ruff binary is used directly, the ruff Python package is not needed
>      substituteInPlace pytest_examples/lint.py \

```suggestion
    substituteInPlace pytest_examples/lint.py \
      --replace-fail "'ruff'" "'${lib.getExe ruff}'"
```
