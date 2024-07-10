From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] python312Packages.pip-chill: init at 1.0.3
Date: Wed, 10 Jul 2024 20:15:11 +0000
Message-ID: <325625.rc1672903473@nixpkgs.nixlore.dev>
In-Reply-To: <325625@nixpkgs.nixlore.dev>
References: <325625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325625#discussion_r1672903473
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pip-chill/default.nix b/pkgs/development/python-modules/pip-chill/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +  dependencies = lib.optionals (pythonAtLeast "3.12") [ setuptools ];
> +
> +  nativeCheckInputs = [
> +    pip
> +    pytestCheckHook
> +  ];
> +
> +  pythonImportsCheck = [ "pip_chill" ];

The order of parameter mostly follow the [phases order](https://nixos.org/manual/nixpkgs/stable/#sec-stdenv-phases). Which is the order in which hooks are executed. Errors usually also follow this order.

I would put `pythonImportsCheck` into `installCheck` phase. Meaning, just before meta, in this case.
