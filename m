From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] uv-sort: init at 0.5.0
Date: Sun, 09 Mar 2025 13:03:50 +0000
Message-ID: <388382.rc1986318541@nixpkgs.nixlore.dev>
In-Reply-To: <388382.patch.699421107e50@nixpkgs.nixlore.dev>
References: <388382@nixpkgs.nixlore.dev> <388382.patch.699421107e50@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388382#discussion_r1986318541
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/uv/uv-sort/package.nix b/pkgs/by-name/uv/uv-sort/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +    typer
> +  ];
> +
> +  build-system = with python3Packages; [
> +    hatchling
> +    uv-dynamic-versioning
> +  ];
> +

The repository's tests should be run
```diff
+ nativeCheckInputs = with python3Packages; [
+   pytestCheckHook
+ ];
```
    All tests pass first time around :)
```console
    pytest flags: -m pytest
============================= test session starts ==============================
platform darwin -- Python 3.12.9, pytest-8.3.4, pluggy-1.5.0
rootdir: /private/tmp/nix-build-uv-sort-0.5.0.drv-0/uv_sort-0.5.0
configfile: pyproject.toml
plugins: returns-0.24.0
collected 7 items                                                              

tests/test_main.py ......                                                [ 85%]
tests/test_version.py .                                                  [100%]

============================== 7 passed in 0.04s ===============================
Finished executing pytestCheckPhase
Running phase: pytestcachePhase
Running phase: pytestRemoveBytecodePhase
/nix/store/d84xy44jal577nj38h4d4i13jfn4b59a-uv-sort-0.5.0
```
