From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.webassets: drop nose dependency
Date: Thu, 22 Aug 2024 19:23:45 +0000
Message-ID: <334483.rc1727692568@nixpkgs.nixlore.dev>
In-Reply-To: <334483.rc1727141196@nixpkgs.nixlore.dev>
References: <334483@nixpkgs.nixlore.dev> <334483.rc1727141196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334483#discussion_r1727692568
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/webassets/default.nix b/pkgs/development/python-modules/webassets/default.nix
> @@ -2,40 +2,66 @@
> [...]
> +  postPatch = ''
> +    # Fix thread attribute "isAlive"
> +    substituteInPlace tests/test_script.py \
> +      --replace-fail "isAlive" "is_alive"
> +  '';
> +
> +  disabledTestPaths = [
> +    "tests/test_filters.py" # no module "distutils"

Still the same outcome:
```
____________________ ERROR collecting tests/test_filters.py ____________________
ImportError while importing test module '/build/webassets-2.0/tests/test_filters.py'.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/l014xp1qxdl6gim3zc0jv3mpxhbp346s-python3-3.12.4/lib/python3.12/importlib/__init__.py:90: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
tests/test_filters.py:15: in <module>
    from distutils.spawn import find_executable
E   ModuleNotFoundError: No module named 'distutils'
```
