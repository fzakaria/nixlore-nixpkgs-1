From: "funkeleinhorn" <funkeleinhorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.pytest-examples: fix disable failing tests
Date: Sat, 09 Mar 2024 21:16:05 +0000
Message-ID: <293285.rc1518665714@nixpkgs.nixlore.dev>
In-Reply-To: <293285.rc1511518286@nixpkgs.nixlore.dev>
References: <293285@nixpkgs.nixlore.dev> <293285.rc1511518286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293285#discussion_r1518665714
X-GitHub-Login: funkeleinhorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-examples/default.nix b/pkgs/development/python-modules/pytest-examples/default.nix
> @@ -59,6 +59,10 @@ buildPythonPackage rec {
>      # Test fails with latest ruff v0.1.2
>      # See https://github.com/pydantic/pytest-examples/issues/26
>      "test_ruff_error"
> +    # Tests fails with python3.12 as they use deprecated functions
> +    # Fixed upstream but not packed as a release yet

Without patch [pydantic/pytest-examples@3bef5d6](https://github.com/pydantic/pytest-examples/commit/3bef5d644fe3fdb076270833768e4c6df9148530) the tests tests/test_run_examples.py::test_run_example_ok_fail and tests/test_run_examples.py::test_run_directly still fail. I now changed the rev back and added the two patches.
