From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Revert "python312Packages.numba: use a single numpy version; don't propagate it"
Date: Thu, 05 Sep 2024 00:00:17 +0000
Message-ID: <338884.c2330344818@nixpkgs.nixlore.dev>
In-Reply-To: <338884@nixpkgs.nixlore.dev>
References: <338884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338884#issuecomment-2330344818
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If there was a single `numpy` version in all of `python3.pkgs`

There is, at least once this PR is merged. Every Python package uses `numpy` rather than `numpy_2`.

> If you'd be able to iterate all usages of numpy_1 and make sure that there are no breakages when that is upgraded to numpy_2, I will let it go.

I already showed you how you'd make sure of that: https://github.com/NixOS/nixpkgs/pull/327446#issuecomment-2323417416

@doronbehar Honestly, you're not engaging with my proposed solutions so I don't see why I should keep arguing against your non-solution.
But again, it's a non-solution because as of right now, `python3.withPackages (ps: [ ps.numba ])` is broken:
```
$ python3 -c "import numba"
Traceback (most recent call last):
  File "<string>", line 1, in <module>
  File "/nix/store/w5af1gfflkph66mrghmqdhvxspz2dl7y-python3-3.12.5-env/lib/python3.12/site-packages/numba/__init__.py", line 54, in <module>
    _ensure_critical_deps()
  File "/nix/store/w5af1gfflkph66mrghmqdhvxspz2dl7y-python3-3.12.5-env/lib/python3.12/site-packages/numba/__init__.py", line 34, in _ensure_critical_deps
    import numpy as np
ModuleNotFoundError: No module named 'numpy'
```
