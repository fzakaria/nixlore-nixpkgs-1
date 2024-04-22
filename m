From: "maxbrunet" <maxbrunet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdm: fix shell completions
Date: Mon, 22 Apr 2024 21:20:09 +0000
Message-ID: <303871.rc1575371074@nixpkgs.nixlore.dev>
In-Reply-To: <303871.rc1574718891@nixpkgs.nixlore.dev>
References: <303871@nixpkgs.nixlore.dev> <303871.rc1574718891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303871#discussion_r1575371074
X-GitHub-Login: maxbrunet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/pdm/default.nix b/pkgs/tools/package-management/pdm/default.nix
> @@ -125,6 +127,9 @@ buildPythonApplication rec {
>  
>      # touches the network
>      "test_find_candidates_from_find_links"
> +  ] ++ lib.optionals stdenv.isDarwin [
> +    # touches the network (pypi.org)
> +    "test_build_with_no_isolation"

Actually I still have it failing if I build it locally 😕

```
pdm> =========================== short test summary info ============================
pdm> SKIPPED [1] tests/test_utils.py:180: Windows test
pdm> FAILED tests/cli/test_build.py::test_build_with_no_isolation[False] - AssertionError: assert 1 == 0
pdm>  +  where 1 = RunResult(exit_code=1, stdout='Building sdist...\n', stderr='See /private/tmp/nix-build-pdm-2.13.2.drv-0/pytest-of-_ni...\nModuleNotFoundError: No module named \'first\'\nWARNING: Add \'-v\' to see the detailed traceback\n', exception=Non
e).exit_code
pdm>  +  and   0 = int(False)
pdm> ============ 1 failed, 840 passed, 1 skipped, 10 warnings in 41.09s ============
```
