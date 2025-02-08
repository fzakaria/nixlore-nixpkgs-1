From: "andrew-isakov" <andrew-isakov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python3{9,10}: build python3{9,10}-doc error
Date: Sat, 08 Feb 2025 08:07:28 +0000
Message-ID: <380291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/380291
X-GitHub-Login: andrew-isakov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug
```
building '/nix/store/f6z3r3my9jkkmdwz2q9l4qy80ckd25bv-python3.9-3.9.21-doc.drv'...
Sourcing sphinx-hook
Running phase: unpackPhase
unpacking source archive /nix/store/6cid1fgj2j73mc2fva8m4v442z8374qq-Python-3.9.21.tar.xz
source root is Python-3.9.21
setting SOURCE_DATE_EPOCH to timestamp 1733248213 of file "Python-3.9.21/setup.py"
Running phase: patchPhase
applying patch /nix/store/iq7bkqv6kxjzhlikslnxl3619faz6zpi-5612471501b05518287ed61c1abcb9ed38c03942.patch
patching file Doc/tools/extensions/pyspecific.py
Hunk #2 succeeded at 110 with fuzz 2 (offset 1 line).
Hunk #3 succeeded at 179 (offset -24 lines).
Hunk #4 succeeded at 358 (offset -24 lines).
Running phase: updateAutotoolsGnuConfigScriptsPhase
Updating Autotools / GNU config script to a newer upstream version: ./config.sub
Updating Autotools / GNU config script to a newer upstream version: ./config.guess
Running phase: installPhase
no Makefile or custom installPhase, doing nothing
Running phase: fixupPhase
Running phase: buildSphinxPhase
Executing buildSphinxPhase
Executing sphinx-build with html builder
Running Sphinx v8.1.3
loading translations [en]... locale_dir /build/Python-3.9.21/Doc/locales/en/LC_MESSAGES does not exist
locale_dir /build/Python-3.9.21/Doc/locales/en/LC_MESSAGES does not exist
done

Original exception:
Traceback (most recent call last):
  File "/nix/store/c6svizg7rcsi02khhlw2rd30z7ljwi2w-python3.12-sphinx-8.1.3/lib/python3.12/site-packages/sphinx/registry.py", line 453, in load_extension
    mod = import_module(extname)
          ^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/0l539chjmcq5kdd43j6dgdjky4sjl7hl-python3-3.12.8/lib/python3.12/importlib/__init__.py", line 90, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "<frozen importlib._bootstrap>", line 1387, in _gcd_import
  File "<frozen importlib._bootstrap>", line 1360, in _find_and_load
  File "<frozen importlib._bootstrap>", line 1331, in _find_and_load_unlocked
  File "<frozen importlib._bootstrap>", line 935, in _load_unlocked
  File "<frozen importlib._bootstrap_external>", line 999, in exec_module
  File "<frozen importlib._bootstrap>", line 488, in _call_with_frames_removed
  File "/build/Python-3.9.21/Doc/tools/extensions/pyspecific.py", line 30, in <module>
    from sphinx.util import status_iterator, logging
ImportError: cannot import name 'status_iterator' from 'sphinx.util' (/nix/store/c6svizg7rcsi02khhlw2rd30z7ljwi2w-python3.12-sphinx-8.1.3/lib/python3.12/site-packages/sphinx/util/__init__.py)


Traceback (most recent call last):
  File "/nix/store/c6svizg7rcsi02khhlw2rd30z7ljwi2w-python3.12-sphinx-8.1.3/lib/python3.12/site-packages/sphinx/registry.py", line 453, in load_extension
    mod = import_module(extname)
          ^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/0l539chjmcq5kdd43j6dgdjky4sjl7hl-python3-3.12.8/lib/python3.12/importlib/__init__.py", line 90, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "<frozen importlib._bootstrap>", line 1387, in _gcd_import
  File "<frozen importlib._bootstrap>", line 1360, in _find_and_load
  File "<frozen importlib._bootstrap>", line 1331, in _find_and_load_unlocked
  File "<frozen importlib._bootstrap>", line 935, in _load_unlocked
  File "<frozen importlib._bootstrap_external>", line 999, in exec_module
  File "<frozen importlib._bootstrap>", line 488, in _call_with_frames_removed
  File "/build/Python-3.9.21/Doc/tools/extensions/pyspecific.py", line 30, in <module>
    from sphinx.util import status_iterator, logging
ImportError: cannot import name 'status_iterator' from 'sphinx.util' (/nix/store/c6svizg7rcsi02khhlw2rd30z7ljwi2w-python3.12-sphinx-8.1.3/lib/python3.12/site-packages/sphinx/util/__init__.py)

The above exception was the direct cause of the following exception:

Traceback (most recent call last):
  File "/nix/store/c6svizg7rcsi02khhlw2rd30z7ljwi2w-python3.12-sphinx-8.1.3/lib/python3.12/site-packages/sphinx/cmd/build.py", line 496, in build_main
    app = Sphinx(
          ^^^^^^^
  File "/nix/store/c6svizg7rcsi02khhlw2rd30z7ljwi2w-python3.12-sphinx-8.1.3/lib/python3.12/site-packages/sphinx/application.py", line 256, in __init__
    self.setup_extension(extension)
  File "/nix/store/c6svizg7rcsi02khhlw2rd30z7ljwi2w-python3.12-sphinx-8.1.3/lib/python3.12/site-packages/sphinx/application.py", line 437, in setup_extension
    self.registry.load_extension(self, extname)
  File "/nix/store/c6svizg7rcsi02khhlw2rd30z7ljwi2w-python3.12-sphinx-8.1.3/lib/python3.12/site-packages/sphinx/registry.py", line 456, in load_extension
    raise ExtensionError(__('Could not import extension %s') % extname,
sphinx.errors.ExtensionError: Could not import extension pyspecific (exception: cannot import name 'status_iterator' from 'sphinx.util' (/nix/store/c6svizg7rcsi02khhlw2rd30z7ljwi2w-python3.12-sphinx-8.1.3/lib/python3.12/site-packages/sphinx/util/__init__.py))

Extension error:
Could not import extension pyspecific (exception: cannot import name 'status_iterator' from 'sphinx.util' (/nix/store/c6svizg7rcsi02khhlw2rd30z7ljwi2w-python3.12-sphinx-8.1.3/lib/python3.12/site-packages/sphinx/util/__init__.py))
error: builder for '/nix/store/f6z3r3my9jkkmdwz2q9l4qy80ckd25bv-python3.9-3.9.21-doc.drv' failed with exit code 2
error: 1 dependencies of derivation '/nix/store/acqk0p1ny0g8dkswvwiwnq0vjdrxxv0f-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/qg7x8q73f8hvbvk5qb78n7yagna5gwak-nixos-system-andrew-25.05beta750470.a3eaf5e8eca7.drv' failed to build
```
### Steps to reproduce

add python39 and run `nixos-rebuild switch`

### Expected behaviour

builded

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.13.1, NixOS, 25.05 (Warbler), 25.05pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - channels(root): `"nix-ld, nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

### Notify maintainers

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/380291
