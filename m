From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python312Packages: init nominal and dependencies
Date: Fri, 06 Jun 2025 13:53:44 +0000
Message-ID: <413747.rc2132245922@nixpkgs.nixlore.dev>
In-Reply-To: <413747.patch.20058c63c0a9@nixpkgs.nixlore.dev>
References: <413747@nixpkgs.nixlore.dev> <413747.patch.20058c63c0a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413747#discussion_r2132245922
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nominal/default.nix b/pkgs/development/python-modules/nominal/default.nix
> @@ -0,0 +1,97 @@
> [...]
> +    "nominal"
> +    "nominal.core"
> +  ];
> +  # skipping mypy check on 3.9 due to the following type check error:
> +  # nominal/thirdparty/pandas/_pandas.py:134: error: Returning Any from function declared to return "Timestamp"  [no-any-return]
> +  #   Found 1 error in 1 file (checked 62 source files)
> +  # skipping tests/cli/test_auth.py::test_good_request because it's impure
> +  checkPhase = ''

Use `pytestCheckHook` instead. We don't care about formatting or mypy.
