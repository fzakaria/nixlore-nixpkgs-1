From: "sinavir" <sinavir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tandoor-recipes: 1.5.12 -> 1.5.16
Date: Sat, 06 Apr 2024 18:15:58 +0000
Message-ID: <302129.rc1554649884@nixpkgs.nixlore.dev>
In-Reply-To: <302129.rc1554635097@nixpkgs.nixlore.dev>
References: <302129@nixpkgs.nixlore.dev> <302129.rc1554635097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302129#discussion_r1554649884
X-GitHub-Login: sinavir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/tandoor-recipes/default.nix b/pkgs/applications/misc/tandoor-recipes/default.nix
> @@ -133,8 +124,13 @@ python.pkgs.pythonPackages.buildPythonPackage rec {
> [...]
>      pytestCheckHook
> +    pytest-asyncio
> +    pytest-cov
>      pytest-django
>      pytest-factoryboy
> +    pytest-html
> +    pytest-xdist
> +    mock

We need to apply this patch if we want to get rid of `pytest-xdist` :
```
diff --git a/pytest.ini b/pytest.ini
index a3d26ec4..8bdf12fb 100644
--- a/pytest.ini
+++ b/pytest.ini
@@ -3,5 +3,5 @@ DJANGO_SETTINGS_MODULE = recipes.test_settings
 testpaths = cookbook/tests
 python_files = tests.py test_*.py *_tests.py
 # uncomment to run coverage reports
-addopts = -n auto --cov=. --cov-report=html:docs/reports/coverage --cov-report=xml:docs/reports/coverage/coverage.xml --junitxml=docs/reports/tests/pytest.xml --html=docs/reports/tests/tests.html
+addopts = --cov=. --cov-report=html:docs/reports/coverage --cov-report=xml:docs/reports/coverage/coverage.xml --junitxml=docs/reports/tests/pytest.xml --html=docs/reports/tests/tests.html
 # addopts = -n auto --junitxml=docs/reports/tests/pytest.xml --html=docs/reports/tests/tests.html
\ No newline at end of file
```

I'm not aware of hydra limitations about parallelism. But my guess is that we have those two solutions regarding to how hydra works :
 - The sandbox hides the "unused" cpus so we need to change nothing
 - We keep `pytest-xdist` but change the `-n auto` to `-n $NIX_BUILD_CORES` (expanding the variable this I don't think `pytest.ini` support variable expansion)
