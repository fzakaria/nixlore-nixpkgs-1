From: "aidalgol" <aidalgol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: onionshare
Date: Fri, 16 Feb 2024 19:02:14 +0000
Message-ID: <289361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/289361
X-GitHub-Login: aidalgol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. `nix build nixpkgs#onionshare`

### Build log
```
Running phase: pytestCheckPhase
Executing pytestCheckPhase
/nix/store/pskzm9d22yd40mwp7akhidihvcb3gq4r-python3.11-pytest-7.4.4/lib/python3.11/site-packages/_pytest/config/__init__.py:331: PluggyTeardownRaisedWarning: A plugin raised an exception during an old-style hookwrapper teardown.
Plugin: helpconfig, Hook: pytest_cmdline_parse
ConftestImportFailure: ImportError: cannot import name 'url_quote' from 'werkzeug.urls' (/nix/store/76h9v12z6h70q47czhszv1l0dg0chkd0-python3.11-werkzeug-3.0.1/lib/python3.11/site-packages/werkzeug/urls.py) (from /build/cli/tests/conftest.py)
For more information see https://pluggy.readthedocs.io/en/stable/api_reference.html#pluggy.PluggyTeardownRaisedWarning
  config = pluginmanager.hook.pytest_cmdline_parse(
ImportError while loading conftest '/build/cli/tests/conftest.py'.
tests/conftest.py:8: in <module>
    from onionshare_cli import common, web
onionshare_cli/__init__.py:30: in <module>
    from .web import Web
onionshare_cli/web/__init__.py:21: in <module>
    from .web import Web
onionshare_cli/web/web.py:40: in <module>
    from .share_mode import ShareModeWeb
onionshare_cli/web/share_mode.py:32: in <module>
    from werkzeug.urls import url_quote
E   ImportError: cannot import name 'url_quote' from 'werkzeug.urls' (/nix/store/76h9v12z6h70q47czhszv1l0dg0chkd0-python3.11-werkzeug-3.0.1/lib/python3.11/site-packages/werkzeug/urls.py)
/nix/store/yq9qag5ak3w15nhcqplnhxpny6295l36-stdenv-linux/setup: line 1582: pop_var_context: head of shell_variables not a function context
```
### Notify maintainers
@lourkeur

### Metadata
```console
❯ nix shell nixpkgs#nix-info -c nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.77, NixOS, 24.05 (Uakari), 24.05.20240215.a4d4fe8`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/home/aidan/.nix-defexpr/channels/nixpkgs`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/289361
