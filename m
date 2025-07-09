From: "robsliwi" <robsliwi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ansible-doctor: 2.0.4 -> 7.0.8
Date: Wed, 09 Jul 2025 18:03:58 +0000
Message-ID: <422258.rc2195678435@nixpkgs.nixlore.dev>
In-Reply-To: <422258.patch.7dc6f0653ce2@nixpkgs.nixlore.dev>
References: <422258@nixpkgs.nixlore.dev> <422258.patch.7dc6f0653ce2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422258#discussion_r2195678435
X-GitHub-Login: robsliwi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dynaconf/default.nix b/pkgs/development/python-modules/dynaconf/default.nix
> @@ -0,0 +1,106 @@
> [...]
> +    "tests/test_cli.py"
> +    # sqlite3.OperationalError: no such table: auth_user
> +    "tests_functional/django_pytest/app/tests/test_app.py::test_admin_user"
> +    # unable connect port
> +    "tests/test_redis.py"
> +    # need docker
> +    "tests/test_vault.py"
> +  ];

Seems like `tests/test_yaml_loader.py` should be disabled as well to get `dynaconf` through the checkPhase, see the error logs of https://github.com/NixOS/nixpkgs/pull/422258#issuecomment-3053522102
