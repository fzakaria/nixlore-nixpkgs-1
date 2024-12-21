From: "expenses" <expenses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: openusd: usdview fails to start with ModuleNotFoundError: No module named 'distutils'
Date: Sat, 21 Dec 2024 05:16:31 +0000
Message-ID: <367007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/367007
X-GitHub-Login: expenses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

Same issue as https://github.com/NixOS/nixpkgs/issues/354203:

>Thonny uses the distutils module to fetch information about modules to install. However, since python312, distutils is no longer included as a standard module. Since Thonny depends on 'python3' it uses python312 by default. Either distutils needs to be explicitly included in the package.nix, or python311 should be specified.

Full traceback:
```
Traceback (most recent call last):
  File "/nix/store/5b5aqbw28y69grcprglaaljxw0a15p9f-python3.12-openusd-24.08/bin/..usdview-wrapped-wrapped", line 12, in <module>
    import pxr.Usdviewq as Usdviewq
  File "/nix/store/5b5aqbw28y69grcprglaaljxw0a15p9f-python3.12-openusd-24.08/lib/python3.12/site-packages/pxr/Usdviewq/__init__.py", line 17, in <module>
    from .appController import AppController
  File "/nix/store/5b5aqbw28y69grcprglaaljxw0a15p9f-python3.12-openusd-24.08/lib/python3.12/site-packages/pxr/Usdviewq/appController.py", line 35, in <module>
    from .layerStackContextMenu import LayerStackContextMenu
  File "/nix/store/5b5aqbw28y69grcprglaaljxw0a15p9f-python3.12-openusd-24.08/lib/python3.12/site-packages/pxr/Usdviewq/layerStackContextMenu.py", line 13, in <module>
    from pxr.UsdUtils.toolPaths import FindUsdBinary
  File "/nix/store/5b5aqbw28y69grcprglaaljxw0a15p9f-python3.12-openusd-24.08/lib/python3.12/site-packages/pxr/UsdUtils/toolPaths.py", line 10, in <module>
    from distutils.spawn import find_executable
ModuleNotFoundError: No module named 'distutils'
```
Previous versions work, it's not a big deal and doesn't need to be fixed until after the new year.

## Steps To Reproduce

Steps to reproduce the behavior:

1. Run `nix shell nixpkgs#openusd -c usdview`

## Notify maintainers

@shaddydc @gador

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/367007
