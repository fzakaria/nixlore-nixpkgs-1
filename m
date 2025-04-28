From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python3Packages.tree-sitter-grammars.tree-sitter-*
Date: Mon, 28 Apr 2025 23:36:34 +0000
Message-ID: <402677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/402677
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce

(Almost) all Python tree-sitter grammars introduced in #320783 are failing on aarch64-darwin and x86_64-darwin: https://zh.fail/failed/by-maintainer/stepbrobd.html

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/294870172

### Relevant log output
```console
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
/nix/store/l3797z8ybpgk14ara7z0ld4hsnrpnvyv-pytest-check-hook/nix-support/setup-hook: line 41: warning: command substitution: 1 unterminated here-document
Using pytestCheckPhase
Running phase: unpackPhase
unpacking source archive /nix/store/zjmb4hrp0qbqrvhw3nfgfmqzx198zpyq-python-tree-sitter-bash-source
source root is python-tree-sitter-bash-source
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
Executing setuptoolsBuildPhase
setup.py build flags: ''
/nix/store/3bi3wxrjhyc1afxv1bissnjq93zd5yk7-python3.12-setuptools-78.1.0/lib/python3.12/site-packages/setuptools/config/_apply_pyprojecttoml.py:82: SetuptoolsDeprecationWarning: `project.license` as a TOML table is deprecated
!!

        ********************************************************************************
        Please use a simple string containing a SPDX expression for `project.license`. You can also use `project.license-files`. (Both options available on setuptools>=77.0.0).

        By 2026-Feb-18, you need to update your project and remove deprecated calls
        or your builds will no longer be supported.

        See https://packaging.python.org/en/latest/guides/writing-pyproject-toml/#license for details.
        ********************************************************************************

!!
  corresp(dist, value, root_dir)
/nix/store/3bi3wxrjhyc1afxv1bissnjq93zd5yk7-python3.12-setuptools-78.1.0/lib/python3.12/site-packages/setuptools/config/expand.py:128: SetuptoolsWarning: File '/private/tmp/nix-build-python3.12-python-tree-sitter-bash-0.25.3.drv-0/python-tree-sitter-bash-source/README.md' cannot be found
  for path in _filter_existing_files(_filepaths)
/nix/store/3bi3wxrjhyc1afxv1bissnjq93zd5yk7-python3.12-setuptools-78.1.0/lib/python3.12/site-packages/setuptools/config/_apply_pyprojecttoml.py:61: SetuptoolsDeprecationWarning: License classifiers are deprecated.
!!

        ********************************************************************************
        Please consider removing the following classifiers in favor of a SPDX license expression:

        License :: OSI Approved :: MIT License

        See https://packaging.python.org/en/latest/guides/writing-pyproject-toml/#license for details.
        ********************************************************************************

!!
  dist._finalize_license_expression()
/nix/store/3bi3wxrjhyc1afxv1bissnjq93zd5yk7-python3.12-setuptools-78.1.0/lib/python3.12/site-packages/setuptools/dist.py:759: SetuptoolsDeprecationWarning: License classifiers are deprecated.
!!

        ********************************************************************************
        Please consider removing the following classifiers in favor of a SPDX license expression:

        License :: OSI Approved :: MIT License

        See https://packaging.python.org/en/latest/guides/writing-pyproject-toml/#license for details.
        ********************************************************************************

!!
  self._finalize_license_expression()
running bdist_wheel
running build
running build_py
creating build/lib.macosx-11.3-arm64-cpython-312/tree_sitter_bash
copying tree_sitter_bash/__init__.py -> build/lib.macosx-11.3-arm64-cpython-312/tree_sitter_bash
running egg_info
creating tree_sitter_bash.egg-info
writing tree_sitter_bash.egg-info/PKG-INFO
writing dependency_links to tree_sitter_bash.egg-info/dependency_links.txt
writing requirements to tree_sitter_bash.egg-info/requires.txt
writing top-level names to tree_sitter_bash.egg-info/top_level.txt
writing manifest file 'tree_sitter_bash.egg-info/SOURCES.txt'
reading manifest file 'tree_sitter_bash.egg-info/SOURCES.txt'
writing manifest file 'tree_sitter_bash.egg-info/SOURCES.txt'
copying tree_sitter_bash/binding.c -> build/lib.macosx-11.3-arm64-cpython-312/tree_sitter_bash
running build_ext
building '_binding' extension
creating build/temp.macosx-11.3-arm64-cpython-312/tree_sitter_bash
clang -fno-strict-overflow -Wsign-compare -Wunreachable-code -DNDEBUG -g -O3 -Wall -I/nix/store/919gvghn3vswy3ykwjym8pn4wsybpg1s-libxcrypt-4.4.38/include -I/nix/store/xzjghvsg4fhr2vv6h4scihsdrgk4i76w-python3-3.12.9/include/python3.12 -c tree_sitter_bash/binding.c -o build/temp.macosx-11.3-arm64-cpython-312/tree_sitter_bash/binding.o -std=c11
clang: warning: argument unused during compilation: '-fno-strict-overflow' [-Wunused-command-line-argument]
clang -bundle -undefined dynamic_lookup -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bzip2-1.0.8/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-expat-2.7.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libffi-39/lib -L/nix/store/919gvghn3vswy3ykwjym8pn4wsybpg1s-libxcrypt-4.4.38/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-mpdecimal-4.0.0/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-ncurses-6.5/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-openssl-3.4.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-sqlite-3.48.0/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-xz-5.8.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zlib-1.3.1/lib -L/nix/store/9pqw19yqy8fqfxg1cis22mv7w945m3zx-tzdata-2025b/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gdbm-1.24-lib/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-readline-8.2p13/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bzip2-1.0.8/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-expat-2.7.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libffi-39/lib -L/nix/store/919gvghn3vswy3ykwjym8pn4wsybpg1s-libxcrypt-4.4.38/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-mpdecimal-4.0.0/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-ncurses-6.5/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-openssl-3.4.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-sqlite-3.48.0/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-xz-5.8.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zlib-1.3.1/lib -L/nix/store/9pqw19yqy8fqfxg1cis22mv7w945m3zx-tzdata-2025b/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gdbm-1.24-lib/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-readline-8.2p13/lib build/temp.macosx-11.3-arm64-cpython-312/tree_sitter_bash/binding.o /nix/store/yvpf8xahiwvh8qf0n37zxvnj883zancs-tree-sitter-bash-grammar-0.25.3/parser -L/nix/store/xzjghvsg4fhr2vv6h4scihsdrgk4i76w-python3-3.12.9/lib -o build/lib.macosx-11.3-arm64-cpython-312/tree_sitter_bash/_binding.cpython-312-darwin.so
ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bzip2-1.0.8/lib'
ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-expat-2.7.1/lib'
ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libffi-39/lib'
ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-mpdecimal-4.0.0/lib'
ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-ncurses-6.5/lib'
ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-openssl-3.4.1/lib'
ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-sqlite-3.48.0/lib'
ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-xz-5.8.1/lib'
ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zlib-1.3.1/lib'
ld: warning: directory not found for option '-L/nix/store/9pqw19yqy8fqfxg1cis22mv7w945m3zx-tzdata-2025b/lib'
ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gdbm-1.24-lib/lib'
ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-readline-8.2p13/lib'
ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bzip2-1.0.8/lib'
ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-expat-2.7.1/lib'
ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libffi-39/lib'
ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-mpdecimal-4.0.0/lib'
ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-ncurses-6.5/lib'
ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-openssl-3.4.1/lib'
ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-sqlite-3.48.0/lib'
ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-xz-5.8.1/lib'
ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zlib-1.3.1/lib'
ld: warning: directory not found for option '-L/nix/store/9pqw19yqy8fqfxg1cis22mv7w945m3zx-tzdata-2025b/lib'
ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gdbm-1.24-lib/lib'
ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-readline-8.2p13/lib'
/nix/store/3bi3wxrjhyc1afxv1bissnjq93zd5yk7-python3.12-setuptools-78.1.0/lib/python3.12/site-packages/setuptools/_distutils/cmd.py:90: SetuptoolsDeprecationWarning: setup.py install is deprecated.
!!

        ********************************************************************************
        Please avoid running ``setup.py`` directly.
        Instead, use pypa/build, pypa/installer or other
        standards-based tools.

        See https://blog.ganssle.io/articles/2021/10/setup-py-deprecated.html for details.
        ********************************************************************************

!!
  self.initialize_options()
installing to build/bdist.macosx-11.3-arm64/wheel
running install
running install_lib
creating build/bdist.macosx-11.3-arm64/wheel
creating build/bdist.macosx-11.3-arm64/wheel/tree_sitter_bash
copying build/lib.macosx-11.3-arm64-cpython-312/tree_sitter_bash/_binding.cpython-312-darwin.so -> build/bdist.macosx-11.3-arm64/wheel/./tree_sitter_bash
copying build/lib.macosx-11.3-arm64-cpython-312/tree_sitter_bash/binding.c -> build/bdist.macosx-11.3-arm64/wheel/./tree_sitter_bash
copying build/lib.macosx-11.3-arm64-cpython-312/tree_sitter_bash/__init__.py -> build/bdist.macosx-11.3-arm64/wheel/./tree_sitter_bash
running install_egg_info
Copying tree_sitter_bash.egg-info to build/bdist.macosx-11.3-arm64/wheel/./tree_sitter_bash-0.25.3-py3.12.egg-info
running install_scripts
creating build/bdist.macosx-11.3-arm64/wheel/tree_sitter_bash-0.25.3.dist-info/WHEEL
creating 'dist/tree_sitter_bash-0.25.3-cp312-cp312-macosx_11_0_arm64.whl' and adding 'build/bdist.macosx-11.3-arm64/wheel' to it
adding 'tree_sitter_bash/__init__.py'
adding 'tree_sitter_bash/_binding.cpython-312-darwin.so'
adding 'tree_sitter_bash/binding.c'
adding 'tree_sitter_bash-0.25.3.dist-info/METADATA'
adding 'tree_sitter_bash-0.25.3.dist-info/WHEEL'
adding 'tree_sitter_bash-0.25.3.dist-info/top_level.txt'
adding 'tree_sitter_bash-0.25.3.dist-info/RECORD'
removing build/bdist.macosx-11.3-arm64/wheel
Finished executing setuptoolsBuildPhase
Running phase: installPhase
Executing pypaInstallPhase
Successfully installed tree_sitter_bash-0.25.3-cp312-cp312-macosx_11_0_arm64.whl
Finished executing pypaInstallPhase
Running phase: pythonOutputDistPhase
Executing pythonOutputDistPhase
Finished executing pythonOutputDistPhase
Running phase: fixupPhase
checking for references to /private/tmp/nix-build-python3.12-python-tree-sitter-bash-0.25.3.drv-0/ in /nix/store/g3m7wic9iqwy10hd6n70bwq2nnisjdrx-python3.12-python-tree-sitter-bash-0.25.3...
patching script interpreter paths in /nix/store/g3m7wic9iqwy10hd6n70bwq2nnisjdrx-python3.12-python-tree-sitter-bash-0.25.3
stripping (with command strip and flags -S) in  /nix/store/g3m7wic9iqwy10hd6n70bwq2nnisjdrx-python3.12-python-tree-sitter-bash-0.25.3/lib
checking for references to /private/tmp/nix-build-python3.12-python-tree-sitter-bash-0.25.3.drv-0/ in /nix/store/wsf5mqk376yr1qyz21pwbrvnkapgn5zk-python3.12-python-tree-sitter-bash-0.25.3-dist...
patching script interpreter paths in /nix/store/wsf5mqk376yr1qyz21pwbrvnkapgn5zk-python3.12-python-tree-sitter-bash-0.25.3-dist
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
Running phase: pythonRemoveBinBytecodePhase
Running phase: pythonImportsCheckPhase
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: tree_sitter_bash
Traceback (most recent call last):
  File "<string>", line 1, in <module>
  File "<string>", line 1, in <lambda>
  File "/nix/store/xzjghvsg4fhr2vv6h4scihsdrgk4i76w-python3-3.12.9/lib/python3.12/importlib/__init__.py", line 90, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "<frozen importlib._bootstrap>", line 1387, in _gcd_import
  File "<frozen importlib._bootstrap>", line 1360, in _find_and_load
  File "<frozen importlib._bootstrap>", line 1331, in _find_and_load_unlocked
  File "<frozen importlib._bootstrap>", line 935, in _load_unlocked
  File "<frozen importlib._bootstrap_external>", line 999, in exec_module
  File "<frozen importlib._bootstrap>", line 488, in _call_with_frames_removed
  File "/nix/store/g3m7wic9iqwy10hd6n70bwq2nnisjdrx-python3.12-python-tree-sitter-bash-0.25.3/lib/python3.12/site-packages/tree_sitter_bash/__init__.py", line 1, in <module>
    from ._binding import language
ImportError: dlopen(/nix/store/g3m7wic9iqwy10hd6n70bwq2nnisjdrx-python3.12-python-tree-sitter-bash-0.25.3/lib/python3.12/site-packages/tree_sitter_bash/_binding.cpython-312-darwin.so, 0x0002): Library not loaded: parser
  Referenced from: <B2DC02FF-5ADD-380C-BE52-F82503D80F39> /nix/store/g3m7wic9iqwy10hd6n70bwq2nnisjdrx-python3.12-python-tree-sitter-bash-0.25.3/lib/python3.12/site-packages/tree_sitter_bash/_binding.cpython-312-darwin.so
  Reason: tried: 'parser' (no such file), '/System/Volumes/Preboot/Cryptexes/OSparser' (no such file), 'parser' (no such file), '/usr/local/lib/parser' (no such file), '/usr/lib/parser' (no such file, not in dyld cache), '/nix/store/g3m7wic9iqwy10hd6n70bwq2nnisjdrx-python3.12-python-tree-sitter-bash-0.25.3/parser' (no such file), '/System/Volumes/Preboot/Cryptexes/OS/nix/store/g3m7wic9iqwy10hd6n70bwq2nnisjdrx-python3.12-python-tree-sitter-bash-0.25.3/parser' (no such file), '/nix/store/g3m7wic9iqwy10hd6n70bwq2nnisjdrx-python3.12-python-tree-sitter-bash-0.25.3/parser' (no such file), '/usr/local/lib/parser' (no such file), '/usr/lib/parser' (no such file, not in dyld cache)
```
### Additional context

All failed due to `Library not loaded: parser` (see last couple lines of error log)

### System metadata
```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.5.0, macOS 15.5`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.2`
 - nixpkgs: `/nix/store/707m8gfbdyxhg1sgkiw5x9zh84ya012r-source`
```
### Notify maintainers

@A-jay98 @adfaure @mightyiam @stepbrobd

cc: @fricklerhandwerk

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/402677
