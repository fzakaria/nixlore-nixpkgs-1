From: "DrTeagle" <DrTeagle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: Pymol
Date: Sun, 05 Jan 2025 03:01:25 +0000
Message-ID: <371046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/371046
X-GitHub-Login: DrTeagle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Steps To Reproduce

Steps to reproduce the behavior:

1. build pymol

## Build log

Build Log
```
error: builder for '/nix/store/rlvzvpdmzhglm2cwcv0j42sdji50p768-pymol-3.0.0.drv' failed with exit code 1;
       last 25 log lines:
       >                 raise AttributeError("`numpy.distutils` is not available from "
       >                                      "Python 3.12 onwards", name=None)
       >
       >         if attr in __future_scalars__:
       >             # And future warnings for those that will change, but also give
       >             # the AttributeError
       >             warnings.warn(
       >                 f"In the future `np.{attr}` will be defined as the "
       >                 "corresponding NumPy scalar.", FutureWarning, stacklevel=2)
       >
       >         if attr in __former_attrs__:
       >             raise AttributeError(__former_attrs__[attr], name=None)
       >
       >         if attr in __expired_attributes__:
       > >           raise AttributeError(
       >                 f"`np.{attr}` was removed in the NumPy 2.0 release. "
       >                 f"{__expired_attributes__[attr]}",
       >                 name=None
       >             )
       > E           AttributeError: `np.asfarray` was removed in the NumPy 2.0 release. Use `np.asarray` with a proper dtype instead.
       >
       > /nix/store/8y0ibahym22givsbmz5z636gwxw1k7zk-python3.11-numpy-2.2.0/lib/python3.11/site-packages/numpy/__init__.py:400: AttributeError
       > =========================== short test summary info ============================
       > FAILED tests/api/chempybrick.py::TestChempyBrick::test - AttributeError: `np.asfarray` was removed in the NumPy 2.0 release. Use `np...
       > ========== 1 failed, 646 passed, 326 skipped, 8 deselected in 32.41s ===========
       For full logs, run 'nix log /nix/store/rlvzvpdmzhglm2cwcv0j42sdji50p768-pymol-3.0.0.drv'.
error: 1 dependencies of derivation '/nix/store/ymk30cfzs5dr4j54xh1ws0znzvarrxq4-nix-shell-env.drv' failed to build
```
## Additional context

using latest nixos-unstable commit(devshell, waiting for my other issues to be fixed b4 updating system input)

## Metadata

- system: `"x86_64-linux"`
 - host os: `Linux 6.12.5, NixOS, 25.05 (Warbler), 25.05.20241219.d70bd19`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - channels(root): `"nixos-24.05"`
 - nixpkgs: `/nix/store/8fwsiv0hd7nw1brkvka0jf1frk3m7qkr-source`

## Notify maintainers
@tomoyat1 @samlich

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/371046
