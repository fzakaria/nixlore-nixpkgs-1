From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.scikit-rf: 0.29.0 -> 0.29.1; fix build
Date: Fri, 10 Nov 2023 04:20:37 +0000
Message-ID: <266389.rc1388881600@nixpkgs.nixlore.dev>
In-Reply-To: <266389.rc1388469480@nixpkgs.nixlore.dev>
References: <266389@nixpkgs.nixlore.dev> <266389.rc1388469480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266389#discussion_r1388881600
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scikit-rf/default.nix b/pkgs/development/python-modules/scikit-rf/default.nix
> @@ -99,6 +102,10 @@ buildPythonPackage rec {
>      pytestCheckHook
>    ];
>  
> +  # test_calibration.py generates a divide by zero error on darwin
> +  disabledTestPaths =
> +    lib.optional stdenv.isDarwin "skrf/calibration/tests/test_calibration.py";

ok -- a kind person ran the test code on macos:

```py
#! /usr/bin/env nix-shell
#! nix-shell -i python3 -p "python3.withPackages(p: [p.numpy])"
import numpy as np
print(np.__version__)
a = np.array([[5.e-8+0.j, 1+0.j], [1+0.j, 5.e-8+0.j]])
print(a)
print(np.linalg.det(a))
```

```console
./test.py
1.25.2
[[5.e-08+0.j 1.e+00+0.j]
 [1.e+00+0.j 5.e-08+0.j]]
/nix/store/rpdx49knxarbr4lmkwfi5l0461lyp6bd-python3-3.11.6-env/lib/python3.11/site-packages/numpy/linalg/linalg.py:2180: RuntimeWarning: divide by zero encountered in det
  r = _umath_linalg.det(a, signature=signature)
/nix/store/rpdx49knxarbr4lmkwfi5l0461lyp6bd-python3-3.11.6-env/lib/python3.11/site-packages/numpy/linalg/linalg.py:2180: RuntimeWarning: invalid value encountered in det
  r = _umath_linalg.det(a, signature=signature)
```

so the failure seems to be unrelated to to scikit-rt
