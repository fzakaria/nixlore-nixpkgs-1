From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add sphinx immaterial theme at version 0.11.11
Date: Thu, 01 Aug 2024 14:12:48 +0000
Message-ID: <319350.rc1700278899@nixpkgs.nixlore.dev>
In-Reply-To: <319350.r2212974825@nixpkgs.nixlore.dev>
References: <319350@nixpkgs.nixlore.dev> <319350.r2212974825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319350#discussion_r1700278899
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sphinx-immaterial/default.nix b/pkgs/development/python-modules/sphinx-immaterial/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +
> +  nativeBuildInputs = [
> +    setuptools
> +    poetry-core
> +    setuptools-scm
> +    nodejs_18
> +    npmHooks.npmConfigHook
> +  ];

```suggestion
  build-system = [
    poetry-core
    setuptools-scm
  ];

  nativeBuildInputs = [
    nodejs_18
    npmHooks.npmConfigHook
  ];

  dependencies = [
    sphinx
    pydantic
    pydantic-extra-types
    appdirs
  ];
```
