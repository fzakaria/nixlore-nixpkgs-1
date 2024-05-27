From: "smaret" <smaret@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python312Packages.astroquery
Date: Mon, 27 May 2024 12:13:32 +0000
Message-ID: <315068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/315068
X-GitHub-Login: smaret
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1.  `nix-build -I . -A python312Packages.astroquery`

### Build log
```
Executing setuptoolsBuildPhase
setup.py:14: DeprecationWarning: distutils Version classes are deprecated. Use packaging.version instead.
  if LooseVersion(setuptools.__version__) < '30.3':
Traceback (most recent call last):
  File "/private/tmp/nix-build-python3.12-astropy-helpers-4.0.1.drv-0/astropy-helpers-4.0.1/nix_run_setup", line 8, in <module>
    exec(compile(getattr(tokenize, 'open', open)(__file__).read().replace('\\r\\n', '\\n'), __file__, 'exec'))
  File "setup.py", line 22, in <module>
    from astropy_helpers.version_helpers import generate_version_py  # noqa
    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/private/tmp/nix-build-python3.12-astropy-helpers-4.0.1.drv-0/astropy-helpers-4.0.1/astropy_helpers/version_helpers.py", line 34, in <module>
    from .distutils_helpers import is_distutils_display_option
  File "/private/tmp/nix-build-python3.12-astropy-helpers-4.0.1.drv-0/astropy-helpers-4.0.1/astropy_helpers/distutils_helpers.py", line 18, in <module>
    from .utils import silence
  File "/private/tmp/nix-build-python3.12-astropy-helpers-4.0.1.drv-0/astropy-helpers-4.0.1/astropy_helpers/utils.py", line 4, in <module>
    import imp
ModuleNotFoundError: No module named 'imp'
/nix/store/9kswmdwjwz05aawgcbxg9krsxq00rgih-stdenv-darwin/setup: line 1587: pop_var_context: head of shell_variables not a function context
```
### Notify maintainers

@smaret

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 23.4.0, macOS 14.4.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.21.0`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/315068
