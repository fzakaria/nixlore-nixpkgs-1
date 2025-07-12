From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/python3Packages: pytest segfaults across multiple packages on Apple silicon
Date: Sat, 12 Jul 2025 20:03:25 +0000
Message-ID: <423831.c3066012133@nixpkgs.nixlore.dev>
In-Reply-To: <423831@nixpkgs.nixlore.dev>
References: <423831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/423831#issuecomment-3066012133
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And here comes a similar segfault without pytorch (while building `python3Packages.sqlite-vec` for x86_64-darwin. It's fine during `nix-build` and fails during `nixpkgs-review` (!)

```sh
  File "/nix/store/snwhgxnn0ys84a8bx2gi3f6xrdcx38fs-python3.12-pluggy-1.6.0/lib/python3.12/site-packages/pluggy/_manager.py", line 120 in _hookexec
  File "/nix/store/snwhgxnn0ys84a8bx2gi3f6xrdcx38fs-python3.12-pluggy-1.6.0/lib/python3.12/site-packages/pluggy/_hooks.py", line 512 in __call__
  File "/nix/store/ymyww3j90qaaxp1c61xw9jx1vwvkpgj3-python3.12-pytest-8.3.5/lib/python3.12/site-packages/_pytest/main.py", line 362 in pytest_runtestloop
  File "/nix/store/snwhgxnn0ys84a8bx2gi3f6xrdcx38fs-python3.12-pluggy-1.6.0/lib/python3.12/site-packages/pluggy/_callers.py", line 121 in _multicall
  File "/nix/store/snwhgxnn0ys84a8bx2gi3f6xrdcx38fs-python3.12-pluggy-1.6.0/lib/python3.12/site-packages/pluggy/_manager.py", line 120 in _hookexec
  File "/nix/store/snwhgxnn0ys84a8bx2gi3f6xrdcx38fs-python3.12-pluggy-1.6.0/lib/python3.12/site-packages/pluggy/_hooks.py", line 512 in __call__
  File "/nix/store/ymyww3j90qaaxp1c61xw9jx1vwvkpgj3-python3.12-pytest-8.3.5/lib/python3.12/site-packages/_pytest/main.py", line 337 in _main
  File "/nix/store/ymyww3j90qaaxp1c61xw9jx1vwvkpgj3-python3.12-pytest-8.3.5/lib/python3.12/site-packages/_pytest/main.py", line 283 in wrap_session
  File "/nix/store/ymyww3j90qaaxp1c61xw9jx1vwvkpgj3-python3.12-pytest-8.3.5/lib/python3.12/site-packages/_pytest/main.py", line 330 in pytest_cmdline_main
  File "/nix/store/snwhgxnn0ys84a8bx2gi3f6xrdcx38fs-python3.12-pluggy-1.6.0/lib/python3.12/site-packages/pluggy/_callers.py", line 121 in _multicall
  File "/nix/store/snwhgxnn0ys84a8bx2gi3f6xrdcx38fs-python3.12-pluggy-1.6.0/lib/python3.12/site-packages/pluggy/_manager.py", line 120 in _hookexec
  File "/nix/store/snwhgxnn0ys84a8bx2gi3f6xrdcx38fs-python3.12-pluggy-1.6.0/lib/python3.12/site-packages/pluggy/_hooks.py", line 512 in __call__
  File "/nix/store/ymyww3j90qaaxp1c61xw9jx1vwvkpgj3-python3.12-pytest-8.3.5/lib/python3.12/site-packages/_pytest/config/__init__.py", line 175 in main
  File "/nix/store/ymyww3j90qaaxp1c61xw9jx1vwvkpgj3-python3.12-pytest-8.3.5/lib/python3.12/site-packages/_pytest/config/__init__.py", line 201 in console_main
  File "/nix/store/ymyww3j90qaaxp1c61xw9jx1vwvkpgj3-python3.12-pytest-8.3.5/lib/python3.12/site-packages/pytest/__main__.py", line 9 in 
  File "", line 88 in _run_code
  File "", line 198 in _run_module_as_main
Extension modules: numpy._core._multiarray_umath, numpy.linalg._umath_linalg (total: 2)

/nix/store/597aci5k85simnpr10aijb5lm14gx8hs-pytest-check-hook/nix-support/setup-hook: line 23:  5317 Illegal instruction: 4  /nix/store/q2y1zwszjmsap7r6nbk4dxbcsm47abfx-python3-3.12.11/bin/python3.12 "${flagsArray[@]}"
```

I'm starting to wonder if the common denominator is the `pytestCheckHook` on Darwin. But why these packages?
