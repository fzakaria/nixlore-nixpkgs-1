From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.scikit-rf: 0.29.0 -> 0.29.1; fix build
Date: Fri, 10 Nov 2023 01:07:22 +0000
Message-ID: <266389.rc1388754502@nixpkgs.nixlore.dev>
In-Reply-To: <266389.rc1388469480@nixpkgs.nixlore.dev>
References: <266389@nixpkgs.nixlore.dev> <266389.rc1388469480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266389#discussion_r1388754502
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

I'm confused how this is failing. if i am reading the log correctly -- and the matrix in the log matches matches when i add an assert on x64 linux before the call to det -- it seems like this 2x2 matrix is triggering the issue.

```
array([[5.e-08+0.j, 1.e+00+0.j],
       [1.e+00+0.j, 5.e-08+0.j]])
```
and its determinate is the difference of the product of the diagonals (ad-bc) so not sure where the division by zero is coming in. feel like i'm missing something as i haven't done any complex linear algebra. anyway, think that darwin aarch64 should be marked broken.

curious if this would fail on aarch64 darwin
```python
#! /usr/bin/env nix-shell
#! nix-shell -i python3 -p "python3.withPackages(p: [p.numpy])"
import numpy as np
print(np.__version__)
a = np.array([[5.e-8+0.j, 1+0.j], [1+0.j, 5.e-8+0.j]])
print(a)
print(np.linalg.det(a))
```
