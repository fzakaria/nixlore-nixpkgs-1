From: "djacu" <djacu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.pytest-responses: init at 0.5.1
Date: Mon, 24 Jun 2024 02:53:31 +0000
Message-ID: <321862.rc1650276907@nixpkgs.nixlore.dev>
In-Reply-To: <321862.rc1650274711@nixpkgs.nixlore.dev>
References: <321862@nixpkgs.nixlore.dev> <321862.rc1650274711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321862#discussion_r1650276907
X-GitHub-Login: djacu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-responses/default.nix b/pkgs/development/python-modules/pytest-responses/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  ];
> +
> +  doCheck = false;
> +  checkPhase = ''
> +    # allow to find the module helper during the test run
> +    export PYTHONPATH=$PYTHONPATH:$PWD/tests
> +    py.test tests
> +  '';

Use `pytestCheckHook` instead of creating your own check phase unless you really need to. Removed `flake8`; it's not needed for building, runtime or testing.
