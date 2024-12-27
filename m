From: "Jayman2000" <Jayman2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: `python313Full.pkgs.six`
Date: Fri, 27 Dec 2024 21:22:16 +0000
Message-ID: <368647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368647
X-GitHub-Login: Jayman2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Steps To Reproduce

Steps to reproduce the behavior:

1. Change directory into a clone of the Nixpkgs repo.

2. Switch to the `release-24.11` branch.

3. Run this command:

    ```
    nix-build -A python313Full.pkgs.six
    ```
## Build log

Build Log
```
Sourcing python-remove-tests-dir-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing python-remove-bin-bytecode-hook.sh
Sourcing setuptools-build-hook
Using setuptoolsBuildPhase
Sourcing pypa-install-hook
Using pypaInstallPhase
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing python-namespaces-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing pytest-check-hook
Using pytestCheckPhase
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/qzfsn8cfr9pfk586iiq5hrcbhcnmv236-six-1.16.0.tar.gz
source root is six-1.16.0
setting SOURCE_DATE_EPOCH to timestamp 1620224296 of file six-1.16.0/setup.cfg
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Executing setuptoolsBuildPhase
/nix/store/yy68klvxkvl0xw8l1891fh09j4x9fy8n-python3.13-setuptools-75.1.1/lib/python3.13/site-packages/setuptools/_distutils/dist.py:261: UserWarning: Unknown distribution option: 'tests_require'
  warnings.warn(msg)
running bdist_wheel
/nix/store/yy68klvxkvl0xw8l1891fh09j4x9fy8n-python3.13-setuptools-75.1.1/lib/python3.13/site-packages/setuptools/_distutils/cmd.py:111: SetuptoolsDeprecationWarning: bdist_wheel.universal is deprecated
!!

        ********************************************************************************
        With Python 2.7 end-of-life, support for building universal wheels
        (i.e., wheels that support both Python 2 and Python 3)
        is being obviated.
        Please discontinue using this option, or if you still need it,
        file an issue with pypa/setuptools describing your use case.

        By 2025-Aug-30, you need to update your project and remove deprecated calls
        or your builds will no longer be supported.
        ********************************************************************************

!!
  self.finalize_options()
running build
running build_py
creating build/lib
copying six.py -> build/lib
/nix/store/yy68klvxkvl0xw8l1891fh09j4x9fy8n-python3.13-setuptools-75.1.1/lib/python3.13/site-packages/setuptools/_distutils/cmd.py:66: SetuptoolsDeprecationWarning: setup.py install is deprecated.
!!

        ********************************************************************************
        Please avoid running ``setup.py`` directly.
        Instead, use pypa/build, pypa/installer or other
        standards-based tools.

        See https://blog.ganssle.io/articles/2021/10/setup-py-deprecated.html for details.
        ********************************************************************************

!!
  self.initialize_options()
installing to build/bdist.linux-x86_64/wheel
running install
running install_lib
creating build/bdist.linux-x86_64/wheel
copying build/lib/six.py -> build/bdist.linux-x86_64/wheel/.
running install_egg_info
running egg_info
writing six.egg-info/PKG-INFO
writing dependency_links to six.egg-info/dependency_links.txt
writing top-level names to six.egg-info/top_level.txt
reading manifest file 'six.egg-info/SOURCES.txt'
reading manifest template 'MANIFEST.in'
no previously-included directories found matching 'documentation/_build'
adding license file 'LICENSE'
writing manifest file 'six.egg-info/SOURCES.txt'
Copying six.egg-info to build/bdist.linux-x86_64/wheel/./six-1.16.0-py3.13.egg-info
running install_scripts
creating build/bdist.linux-x86_64/wheel/six-1.16.0.dist-info/WHEEL
creating 'dist/six-1.16.0-py2.py3-none-any.whl' and adding 'build/bdist.linux-x86_64/wheel' to it
adding 'six.py'
adding 'six-1.16.0.dist-info/LICENSE'
adding 'six-1.16.0.dist-info/METADATA'
adding 'six-1.16.0.dist-info/WHEEL'
adding 'six-1.16.0.dist-info/top_level.txt'
adding 'six-1.16.0.dist-info/RECORD'
removing build/bdist.linux-x86_64/wheel
Finished executing setuptoolsBuildPhase
Running phase: installPhase
@nix { "action": "setPhase", "phase": "installPhase" }
Executing pypaInstallPhase
Successfully installed six-1.16.0-py2.py3-none-any.whl
Finished executing pypaInstallPhase
Running phase: pythonOutputDistPhase
@nix { "action": "setPhase", "phase": "pythonOutputDistPhase" }
Executing pythonOutputDistPhase
Finished executing pythonOutputDistPhase
Running phase: fixupPhase
@nix { "action": "setPhase", "phase": "fixupPhase" }
shrinking RPATHs of ELF executables and libraries in /nix/store/3nw71i4l95jj7p5yn73a2jk1gw0g832g-python3.13-six-1.16.0
checking for references to /build/ in /nix/store/3nw71i4l95jj7p5yn73a2jk1gw0g832g-python3.13-six-1.16.0...
patching script interpreter paths in /nix/store/3nw71i4l95jj7p5yn73a2jk1gw0g832g-python3.13-six-1.16.0
stripping (with command strip and flags -S -p) in  /nix/store/3nw71i4l95jj7p5yn73a2jk1gw0g832g-python3.13-six-1.16.0/lib
shrinking RPATHs of ELF executables and libraries in /nix/store/8hgfwm233casas0pcvqs8qam6d8gn0dq-python3.13-six-1.16.0-dist
checking for references to /build/ in /nix/store/8hgfwm233casas0pcvqs8qam6d8gn0dq-python3.13-six-1.16.0-dist...
patching script interpreter paths in /nix/store/8hgfwm233casas0pcvqs8qam6d8gn0dq-python3.13-six-1.16.0-dist
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
@nix { "action": "setPhase", "phase": "installCheckPhase" }
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
@nix { "action": "setPhase", "phase": "pythonCatchConflictsPhase" }
Running phase: pythonRemoveBinBytecodePhase
@nix { "action": "setPhase", "phase": "pythonRemoveBinBytecodePhase" }
Running phase: pythonImportsCheckPhase
@nix { "action": "setPhase", "phase": "pythonImportsCheckPhase" }
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: six
Running phase: pytestCheckPhase
@nix { "action": "setPhase", "phase": "pytestCheckPhase" }
Executing pytestCheckPhase
============================= test session starts ==============================
platform linux -- Python 3.13.1, pytest-8.3.3, pluggy-1.5.0
rootdir: /build/six-1.16.0
configfile: setup.cfg
collected 200 items                                                            

test_six.py ...........................................................F [ 30%]
........................................................................ [ 66%]
....................................................................     [100%]

=================================== FAILURES ===================================
_________________________ test_move_items[tkinter_tix] _________________________

item_name = 'tkinter_tix'

    @pytest.mark.parametrize("item_name",
                              [item.name for item in six._moved_attributes])
    def test_move_items(item_name):
        """Ensure that everything loads correctly."""
        try:
>           item = getattr(six.moves, item_name)

test_six.py:121: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 
six.py:97: in __get__
    result = self._resolve()
six.py:120: in _resolve
    return _import_module(self.mod)
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

name = 'tkinter.tix'

    def _import_module(name):
        """Import module, returning the module after the last dot."""
>       __import__(name)
E       ModuleNotFoundError: No module named 'tkinter.tix'

six.py:87: ModuleNotFoundError
=============================== warnings summary ===============================
../../nix/store/jxba1p80awyy77f5s3cml5vvhj710xcy-python3.13-pytest-8.3.3/lib/python3.13/site-packages/_pytest/config/__init__.py:1441
  /nix/store/jxba1p80awyy77f5s3cml5vvhj710xcy-python3.13-pytest-8.3.3/lib/python3.13/site-packages/_pytest/config/__init__.py:1441: PytestConfigWarning: Unknown config option: flakes-ignore
  
    self._warn_or_fail_if_strict(f"Unknown config option: {key}\n")

../../nix/store/jxba1p80awyy77f5s3cml5vvhj710xcy-python3.13-pytest-8.3.3/lib/python3.13/site-packages/_pytest/config/__init__.py:1441
  /nix/store/jxba1p80awyy77f5s3cml5vvhj710xcy-python3.13-pytest-8.3.3/lib/python3.13/site-packages/_pytest/config/__init__.py:1441: PytestConfigWarning: Unknown config option: pep8ignore
  
    self._warn_or_fail_if_strict(f"Unknown config option: {key}\n")

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED test_six.py::test_move_items[tkinter_tix] - ModuleNotFoundError: No module named 'tkinter.tix'
================== 1 failed, 199 passed, 2 warnings in 0.38s ===================
```
## Additional context

This doesn’t happen if you use Nixpkgs’s `master` branch. It also doesn’t happen if you try to build `python313.pkgs.six` (without the `Full`).

## Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.6, NixOS, 24.11 (Vicuna), 24.11.711934.4005c3ff7505`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.10`
 - channels(root): `"nixos-24.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

## Notify maintainers

@dotlambda

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/368647
