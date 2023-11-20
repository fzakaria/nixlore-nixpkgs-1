From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.scikit-misc: replace ILP64 libs with LP64
Date: Mon, 20 Nov 2023 18:13:10 +0000
Message-ID: <268698.rc1399574413@nixpkgs.nixlore.dev>
In-Reply-To: <268698.rc1399471314@nixpkgs.nixlore.dev>
References: <268698@nixpkgs.nixlore.dev> <268698.rc1399471314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268698#discussion_r1399574413
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scikit-misc/default.nix b/pkgs/development/python-modules/scikit-misc/default.nix
> @@ -54,9 +48,32 @@ buildPythonPackage rec {
> [...]
> +    pytestCheckHook
> +  ];
> +
> +  # have to move things around to avoid import errors when loading the test
> +  preCheck = ''
> +    mv skmisc/loess/tests .
> +    mv skmisc skm
> +  '';

this still results in the error, unfortunately.
```
==================================== ERRORS ====================================
_____________________ ERROR collecting tests/test_loess.py _____________________
skmisc/__init__.py:15: in <module>
    from skmisc.__config__ import show as show_config  # noqa: F401
E   ModuleNotFoundError: No module named 'skmisc.__config__'

During handling of the above exception, another exception occurred:
/nix/store/ghh2dgix6cfhwglxab5aar02y4qa73xb-python3.11-pytest-7.4.3/lib/python3.11/site-packages/_pytest/runner.py:341: in from_call
    result: Optional[TResult] = func()
...
tests/test_loess.py:9: in <module>
    from skmisc.loess import loess, loess_anova
skmisc/__init__.py:20: in <module>
    raise ImportError('\n\n'.join([err.message, msg]))  # type: ignore
E   AttributeError: 'ModuleNotFoundError' object has no attribute 'message'
```
