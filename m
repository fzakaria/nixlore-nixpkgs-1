From: "nydragon" <nydragon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: lollypop: crash with disabled lastFMSupport
Date: Wed, 17 Jul 2024 15:56:08 +0000
Message-ID: <327954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/327954
X-GitHub-Login: nydragon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Lollypop crashes when lastFMSupport is disabled.

### Steps To Reproduce

Steps to reproduce the behavior:
1. override lollypop to have `lastFMSupport = false;` as input
2. run lollypop

### Expected behavior
The program to run

### Screenshots
```console
Traceback (most recent call last):
  File "/nix/store/ava2xfwq8xn3gliki0zvi1k229gb9hlc-lollypop-1.4.39/bin/.lollypop-wrapped", line 46, in <module>
    from lollypop.application import Application
  File "/nix/store/ava2xfwq8xn3gliki0zvi1k229gb9hlc-lollypop-1.4.39/lib/python3.12/site-packages/lollypop/application.py", line 40, in <module>
    from lollypop.ws_director import DirectorWebService
  File "/nix/store/ava2xfwq8xn3gliki0zvi1k229gb9hlc-lollypop-1.4.39/lib/python3.12/site-packages/lollypop/ws_director.py", line 17, in <module>
    from lollypop.ws_token import TokenWebService
  File "/nix/store/ava2xfwq8xn3gliki0zvi1k229gb9hlc-lollypop-1.4.39/lib/python3.12/site-packages/lollypop/ws_token.py", line 24, in <module>
    from lollypop.helper_passwords import PasswordsHelper
  File "/nix/store/ava2xfwq8xn3gliki0zvi1k229gb9hlc-lollypop-1.4.39/lib/python3.12/site-packages/lollypop/helper_passwords.py", line 14, in <module>
    gi.require_version('Secret', '1')
  File "/nix/store/aiywcy0y5fcmr6j933305p7gg8hpb0y8-python3.12-pygobject-3.48.2/lib/python3.12/site-packages/gi/__init__.py", line 122, in require_version
    raise ValueError('Namespace %s not available' % namespace)
ValueError: Namespace Secret not available
```
### Notify maintainers

@lovesegfault

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.39, NixOS, 24.11 (Vicuna), 24.11.20240712.7e7c39e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - channels(root): `"nixos-24.05"`
 - nixpkgs: `/nix/store/qmh8bas1qni03drm0lnjas2azh7h87cn-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/327954
