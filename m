From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.owslib: 0.31.0 -> 0.32.0
Date: Sat, 26 Oct 2024 11:28:06 +0000
Message-ID: <351024.c2439535324@nixpkgs.nixlore.dev>
In-Reply-To: <351024@nixpkgs.nixlore.dev>
References: <351024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351024#issuecomment-2439535324
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 351024`

---
### `x86_64-darwin`

  :x: 4 packages failed to build:

- python311Packages.cartopy
- python311Packages.cartopy.dist
- python312Packages.cartopy
- python312Packages.cartopy.dist

  :white_check_mark: 4 packages built:

- python311Packages.owslib
- python311Packages.owslib.dist
- python312Packages.owslib
- python312Packages.owslib.dist

Not a regression, the same on master:
```
       > =========================== short test summary info ============================
       > FAILED tests/mpl/test_contour.py::test_contour_plot_bounds - AssertionError:
       > = 1 failed, 640 passed, 6 skipped, 211 deselected, 2 xfailed, 13 warnings in 50.45s =
       For full logs, run 'nix log /nix/store/s6p5amdrp25pjjjbisxcbz6sqqpfcblh-python3.11-cartopy-0.23.0.drv'.
```
```
python3.12-cartopy> E           AssertionError:
python3.12-cartopy> E           Arrays are not almost equal to 6 decimals
python3.12-cartopy> E
python3.12-cartopy> E           Mismatched elements: 1 / 4 (25%)
python3.12-cartopy> E           Max absolute difference: 174731.556
python3.12-cartopy> E           Max relative difference: 0.05408238
python3.12-cartopy> E            x: array([-2763217.   ,  2681906.   ,  -263790.62 ,  3405572.056])
python3.12-cartopy> E            y: array([-2763217.  ,  2681906.  ,  -263790.62,  3230840.5 ])
python3.12-cartopy> /nix/store/d30gb7nm3bnd58a5c3gwnmxywzbls69v-python3-3.12.6/lib/python3.12/contextlib.py:81: AssertionError
```
