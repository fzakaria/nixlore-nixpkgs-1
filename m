From: "x10an14" <x10an14@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: passExtensions.pass-audit: `InstallCheckPhase` fails
Date: Wed, 23 Apr 2025 10:52:02 +0000
Message-ID: <401097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/401097
X-GitHub-Login: x10an14
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

The derivation build fails w/`nixpkgs`'s `flake.lock` config being set to: `github:nixos/nixpkgs/c11863f1e964833214b767f4a369c6e6a7aba141?narHash=sha256-GfpyMzxwkfgRVN0cTGQSkTC0OHhEkv3Jf6Tcjm//qZ0%3D` 

### Steps to reproduce

```nix
environment.systemPackages = let
    myPass = pkgs.pass.withExtensions (e: [
        e.pass-audit
    ]);
in
    [ myPass ];
```

Or the equivalent in say Home-Manager...

### Expected behaviour

It compiles and passes the tests, building the derivation.

### Screenshots

_No response_

### Relevant log output

```console
pass-audit> building '/nix/store/vs1cpsdqbhkilzh2aisna32q29015hgx-pass-audit-1.2.drv'
pass-audit> Sourcing python-remove-tests-dir-hook
pass-audit> Sourcing python-catch-conflicts-hook.sh
pass-audit> Sourcing python-remove-bin-bytecode-hook.sh
pass-audit> Sourcing pypa-build-hook
pass-audit> Using pypaBuildPhase
pass-audit> Sourcing python-runtime-deps-check-hook
pass-audit> Using pythonRuntimeDepsCheckHook
pass-audit> Sourcing pypa-install-hook
pass-audit> Using pypaInstallPhase
pass-audit> Sourcing python-imports-check-hook.sh
pass-audit> Using pythonImportsCheckPhase
pass-audit> Sourcing python-namespaces-hook
pass-audit> Sourcing python-catch-conflicts-hook.sh
pass-audit> Running phase: unpackPhase
pass-audit> unpacking source archive /nix/store/ycfz05qr4nw2rapz694ljzyxpnn10qif-source
pass-audit> source root is source
pass-audit> setting SOURCE_DATE_EPOCH to timestamp 315619200 of file "source/tests/test_pwned.py"
pass-audit> Running phase: patchPhase
pass-audit> applying patch /nix/store/wvh9l9f85nq06br1gjn0rq7xn9pf8w4s-0001-Set-base-to-an-empty-value.patch
pass-audit> patching file setup.py
pass-audit> applying patch /nix/store/xn6iadx452dr401kvqqhvp3q623ynjvw-0002-Fix-audit.bash-setup.patch
pass-audit> patching file audit.bash
pass-audit> patching script interpreter paths in audit.bash
pass-audit> audit.bash: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9nw8b61s8lfdn8fkabxhbz0s775gjhbr-bash-5.2p37/bin/bash"
pass-audit> Running phase: updateAutotoolsGnuConfigScriptsPhase
pass-audit> Running phase: configurePhase
pass-audit> no configure script, doing nothing
pass-audit> Running phase: buildPhase
pass-audit> Executing pypaBuildPhase
pass-audit> Creating a wheel...
pass-audit> pypa build flags: --no-isolation --outdir dist/ --wheel
pass-audit> * Getting build dependencies for wheel...
pass-audit> /nix/store/p3vr4841n1cp0anjj3jgpn5gyrrwjpy2-python3.12-setuptools-78.1.0/lib/python3.12/site-packages/setuptools/dist.py:759: SetuptoolsDeprecationWarning: License classifiers are deprecated.
pass-audit> !!
pass-audit>
pass-audit>         ********************************************************************************
pass-audit>         Please consider removing the following classifiers in favor of a SPDX license expression:
pass-audit>
pass-audit>         License :: OSI Approved :: GNU General Public License v3 or later (GPLv3+)
pass-audit>
pass-audit>         See https://packaging.python.org/en/latest/guides/writing-pyproject-toml/#license for details.
pass-audit>         ********************************************************************************
pass-audit>
pass-audit> !!
pass-audit>   self._finalize_license_expression()
pass-audit> running egg_info
pass-audit> creating pass_audit.egg-info
pass-audit> writing pass_audit.egg-info/PKG-INFO
pass-audit> writing dependency_links to pass_audit.egg-info/dependency_links.txt
pass-audit> writing requirements to pass_audit.egg-info/requires.txt
pass-audit> writing top-level names to pass_audit.egg-info/top_level.txt
pass-audit> writing manifest file 'pass_audit.egg-info/SOURCES.txt'
pass-audit> reading manifest file 'pass_audit.egg-info/SOURCES.txt'
pass-audit> adding license file 'LICENSE'
pass-audit> writing manifest file 'pass_audit.egg-info/SOURCES.txt'
pass-audit> * Building wheel...
pass-audit> /nix/store/p3vr4841n1cp0anjj3jgpn5gyrrwjpy2-python3.12-setuptools-78.1.0/lib/python3.12/site-packages/setuptools/dist.py:759: SetuptoolsDeprecationWarning: License classifiers are deprecated.
pass-audit> !!
pass-audit>
pass-audit>         ********************************************************************************
pass-audit>         Please consider removing the following classifiers in favor of a SPDX license expression:
pass-audit>
pass-audit>         License :: OSI Approved :: GNU General Public License v3 or later (GPLv3+)
pass-audit>
pass-audit>         See https://packaging.python.org/en/latest/guides/writing-pyproject-toml/#license for details.
pass-audit>         ********************************************************************************
pass-audit>
pass-audit> !!
pass-audit>   self._finalize_license_expression()
pass-audit> running bdist_wheel
pass-audit> running build
pass-audit> running build_py
pass-audit> creating build/lib/pass_audit
pass-audit> copying pass_audit/__main__.py -> build/lib/pass_audit
pass-audit> copying pass_audit/passwordstore.py -> build/lib/pass_audit
pass-audit> copying pass_audit/__init__.py -> build/lib/pass_audit
pass-audit> copying pass_audit/audit.py -> build/lib/pass_audit
pass-audit> copying pass_audit/msg.py -> build/lib/pass_audit
pass-audit> installing to build/bdist.linux-x86_64/wheel
pass-audit> running install
pass-audit> running install_lib
pass-audit> creating build/bdist.linux-x86_64/wheel
pass-audit> creating build/bdist.linux-x86_64/wheel/pass_audit
pass-audit> copying build/lib/pass_audit/__main__.py -> build/bdist.linux-x86_64/wheel/./pass_audit
pass-audit> copying build/lib/pass_audit/passwordstore.py -> build/bdist.linux-x86_64/wheel/./pass_audit
pass-audit> copying build/lib/pass_audit/__init__.py -> build/bdist.linux-x86_64/wheel/./pass_audit
pass-audit> copying build/lib/pass_audit/audit.py -> build/bdist.linux-x86_64/wheel/./pass_audit
pass-audit> copying build/lib/pass_audit/msg.py -> build/bdist.linux-x86_64/wheel/./pass_audit
pass-audit> running install_data
pass-audit> creating build/bdist.linux-x86_64/wheel/pass_audit-1.2.data/data
pass-audit> creating build/bdist.linux-x86_64/wheel/pass_audit-1.2.data/data/share/man/man1
pass-audit> copying share/man/man1/pass-audit.1 -> build/bdist.linux-x86_64/wheel/pass_audit-1.2.data/data/share/man/man1
pass-audit> creating build/bdist.linux-x86_64/wheel/pass_audit-1.2.data/data/share/bash-completion/completions
pass-audit> copying share/bash-completion/completions/pass-audit -> build/bdist.linux-x86_64/wheel/pass_audit-1.2.data/data/share/bash-completion/completions
pass-audit> creating build/bdist.linux-x86_64/wheel/pass_audit-1.2.data/data/share/zsh/site-functions
pass-audit> copying share/zsh/site-functions/_pass-audit -> build/bdist.linux-x86_64/wheel/pass_audit-1.2.data/data/share/zsh/site-functions
pass-audit> creating build/bdist.linux-x86_64/wheel/pass_audit-1.2.data/data/lib/password-store/extensions
pass-audit> copying audit.bash -> build/bdist.linux-x86_64/wheel/pass_audit-1.2.data/data/lib/password-store/extensions
pass-audit> running install_egg_info
pass-audit> running egg_info
pass-audit> writing pass_audit.egg-info/PKG-INFO
pass-audit> writing dependency_links to pass_audit.egg-info/dependency_links.txt
pass-audit> writing requirements to pass_audit.egg-info/requires.txt
pass-audit> writing top-level names to pass_audit.egg-info/top_level.txt
pass-audit> reading manifest file 'pass_audit.egg-info/SOURCES.txt'
pass-audit> adding license file 'LICENSE'
pass-audit> writing manifest file 'pass_audit.egg-info/SOURCES.txt'
pass-audit> Copying pass_audit.egg-info to build/bdist.linux-x86_64/wheel/./pass_audit-1.2-py3.12.egg-info
pass-audit> running install_scripts
pass-audit> creating build/bdist.linux-x86_64/wheel/pass_audit-1.2.dist-info/WHEEL
pass-audit> creating '/build/source/dist/.tmp-f8n4pt8z/pass_audit-1.2-py3-none-any.whl' and adding 'build/bdist.linux-x86_64/wheel' to it
pass-audit> adding 'pass_audit/__init__.py'
pass-audit> adding 'pass_audit/__main__.py'
pass-audit> adding 'pass_audit/audit.py'
pass-audit> adding 'pass_audit/msg.py'
pass-audit> adding 'pass_audit/passwordstore.py'
pass-audit> adding 'pass_audit-1.2.data/data/lib/password-store/extensions/audit.bash'
pass-audit> adding 'pass_audit-1.2.data/data/share/bash-completion/completions/pass-audit'
pass-audit> adding 'pass_audit-1.2.data/data/share/man/man1/pass-audit.1'
pass-audit> adding 'pass_audit-1.2.data/data/share/zsh/site-functions/_pass-audit'
pass-audit> adding 'pass_audit-1.2.dist-info/licenses/LICENSE'
pass-audit> adding 'pass_audit-1.2.dist-info/METADATA'
pass-audit> adding 'pass_audit-1.2.dist-info/WHEEL'
pass-audit> adding 'pass_audit-1.2.dist-info/top_level.txt'
pass-audit> adding 'pass_audit-1.2.dist-info/zip-safe'
pass-audit> adding 'pass_audit-1.2.dist-info/RECORD'
pass-audit> removing build/bdist.linux-x86_64/wheel
pass-audit> Successfully built pass_audit-1.2-py3-none-any.whl
pass-audit> Finished creating a wheel...
pass-audit> Finished executing pypaBuildPhase
pass-audit> Running phase: pythonRuntimeDepsCheckHook
pass-audit> Executing pythonRuntimeDepsCheck
pass-audit> Checking runtime dependencies for pass_audit-1.2-py3-none-any.whl
pass-audit> Finished executing pythonRuntimeDepsCheck
pass-audit> Running phase: installPhase
pass-audit> Executing pypaInstallPhase
pass-audit> Successfully installed pass_audit-1.2-py3-none-any.whl
pass-audit> Finished executing pypaInstallPhase
pass-audit> Running phase: pythonOutputDistPhase
pass-audit> Executing pythonOutputDistPhase
pass-audit> Finished executing pythonOutputDistPhase
pass-audit> Running phase: fixupPhase
pass-audit> Moving /nix/store/wb7g63n69h8ihf58rkxrpghj40hyq330-pass-audit-1.2/share/man to /nix/store/gx5qf0px15ypq8zsf2ymdzvv1700bi30-pass-audit-1.2-man/share/man
pass-audit> shrinking RPATHs of ELF executables and libraries in /nix/store/wb7g63n69h8ihf58rkxrpghj40hyq330-pass-audit-1.2
pass-audit> checking for references to /build/ in /nix/store/wb7g63n69h8ihf58rkxrpghj40hyq330-pass-audit-1.2...
pass-audit> patching script interpreter paths in /nix/store/wb7g63n69h8ihf58rkxrpghj40hyq330-pass-audit-1.2
pass-audit> stripping (with command strip and flags -S -p) in  /nix/store/wb7g63n69h8ihf58rkxrpghj40hyq330-pass-audit-1.2/lib
pass-audit> shrinking RPATHs of ELF executables and libraries in /nix/store/gx5qf0px15ypq8zsf2ymdzvv1700bi30-pass-audit-1.2-man
pass-audit> checking for references to /build/ in /nix/store/gx5qf0px15ypq8zsf2ymdzvv1700bi30-pass-audit-1.2-man...
pass-audit> gzipping man pages under /nix/store/gx5qf0px15ypq8zsf2ymdzvv1700bi30-pass-audit-1.2-man/share/man/
pass-audit> patching script interpreter paths in /nix/store/gx5qf0px15ypq8zsf2ymdzvv1700bi30-pass-audit-1.2-man
pass-audit> shrinking RPATHs of ELF executables and libraries in /nix/store/0389a8ydgjygyrvnyklwv3zmpfa5f889-pass-audit-1.2-dist
pass-audit> checking for references to /build/ in /nix/store/0389a8ydgjygyrvnyklwv3zmpfa5f889-pass-audit-1.2-dist...
pass-audit> patching script interpreter paths in /nix/store/0389a8ydgjygyrvnyklwv3zmpfa5f889-pass-audit-1.2-dist
pass-audit> Executing pythonRemoveTestsDir
pass-audit> Finished executing pythonRemoveTestsDir
pass-audit> Running phase: installCheckPhase
pass-audit> .....E....................................
pass-audit>
pass-audit> Error in tests.test_audit.TestPassAudit.test_zxcvbn_strong
pass-audit>   File "/nix/store/fqm9bqqlmaqqr02qbalm1bazp810qfiw-python3-3.12.9/lib/python3.12/unittest/case.py", line 58, in testPartExecutor
pass-audit>     yield
pass-audit>   File "/nix/store/fqm9bqqlmaqqr02qbalm1bazp810qfiw-python3-3.12.9/lib/python3.12/unittest/case.py", line 634, in run
pass-audit>     self._callTestMethod(testMethod)
pass-audit>   File "/nix/store/fqm9bqqlmaqqr02qbalm1bazp810qfiw-python3-3.12.9/lib/python3.12/unittest/case.py", line 589, in _callTestMethod
pass-audit>     if method() is not None:
pass-audit>        ^^^^^^^^
pass-audit>   File "/build/source/tests/test_audit.py", line 49, in test_zxcvbn_strong
pass-audit>     data = tests.getdata('Password/good')
pass-audit>            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
pass-audit>   File "/build/source/tests/__init__.py", line 64, in getdata
pass-audit>     data[path] = store.show(path)
pass-audit>                  ^^^^^^^^^^^^^^^^
pass-audit>   File "/build/source/pass_audit/passwordstore.py", line 105, in show
pass-audit>     data = self._command(['show', path]).split('\n')
pass-audit>            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
pass-audit>   File "/build/source/pass_audit/passwordstore.py", line 72, in _command
pass-audit>     raise PasswordStoreError(f"{stderr} {stdout}")
pass-audit> pass_audit.passwordstore.PasswordStoreError: gpg: WARNING: unsafe permissions on homedir '/build/source/tests/assets/gnupg'
pass-audit> gpg: can't open '/build/source/tests/assets/audit-store/Password/good/10.gpg': No such file or directory
pass-audit> gpg: decrypt_message failed: No such file or directory
pass-audit>
pass-audit>
pass-audit> Ran 42 tests in 1.252s using 16 processes
pass-audit>
pass-audit> FAILED (errors=1, passes=41)
error: builder for '/nix/store/vs1cpsdqbhkilzh2aisna32q29015hgx-pass-audit-1.2.drv' failed with exit code 1;
       last 25 log lines:
       >     yield
       >   File "/nix/store/fqm9bqqlmaqqr02qbalm1bazp810qfiw-python3-3.12.9/lib/python3.12/unittest/case.py", line 634, in run
       >     self._callTestMethod(testMethod)
       >   File "/nix/store/fqm9bqqlmaqqr02qbalm1bazp810qfiw-python3-3.12.9/lib/python3.12/unittest/case.py", line 589, in _callTestMethod
       >     if method() is not None:
       >        ^^^^^^^^
       >   File "/build/source/tests/test_audit.py", line 49, in test_zxcvbn_strong
       >     data = tests.getdata('Password/good')
       >            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
       >   File "/build/source/tests/__init__.py", line 64, in getdata
       >     data[path] = store.show(path)
       >                  ^^^^^^^^^^^^^^^^
       >   File "/build/source/pass_audit/passwordstore.py", line 105, in show
       >     data = self._command(['show', path]).split('\n')
       >            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
       >   File "/build/source/pass_audit/passwordstore.py", line 72, in _command
       >     raise PasswordStoreError(f"{stderr} {stdout}")
       > pass_audit.passwordstore.PasswordStoreError: gpg: WARNING: unsafe permissions on homedir '/build/source/tests/assets/gnupg'
       > gpg: can't open '/build/source/tests/assets/audit-store/Password/good/10.gpg': No such file or directory
       > gpg: decrypt_message failed: No such file or directory
       >
       >
       > Ran 42 tests in 1.252s using 16 processes
       >
       > FAILED (errors=1, passes=41)
       For full logs, run 'nix log /nix/store/vs1cpsdqbhkilzh2aisna32q29015hgx-pass-audit-1.2.drv'.
error: 1 dependencies of derivation '/nix/store/54p1j4wql9zcdjhp6706sja0dngk4pl0-pass-env.drv' failed to build
error: 1 dependencies of derivation '/nix/store/hpy3zg89ihkx1b8h3ss80pq0rwzi1xzz-home-manager-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/khb8mq07jp1n3rlkv49nc9fq1258f1qh-home-manager-path.drv' failed to build
passff-1.22.1.xpi> building '/nix/store/c1r5cjyzf4k6kaiw51vbd9dx4fr3nh9n-passff-1.22.1.xpi.drv'
error: 1 dependencies of derivation '/nix/store/bpxzafny2l9pks4mrwi77xzrcbi0r064-home-manager-generation.drv' failed to build
error: build of '/nix/store/1wwnb5f9rjgg74jjhscrp5i0kiihpfw4-system-manager.drv', '/nix/store/50ii2wclbr7z4k81ngl859inyhri3q45-nixos-system-nixos-25.05.20250421.c11863f.drv', '/nix/store/bpxzafny2l9pks4mrwi77xzrcbi0r064-home-manager-generation.drv', '/nix/store/iig4admxxv8v10g6kqaga03z4xpl7vmc-system-manager.drv', '/nix/store/x0ka7mgdmfx6jj1ssm56q86s33w17yn1-home-manager-generation.drv' failed
┏━ 2 Errors:
 ⋮
┃        >
┃        >
┃        > Ran 42 tests in 1.252s using 16 processes
┃        >
┃        > FAILED (errors=1, passes=41)
┃        For full logs, run 'nix log /nix/store/vs1cpsdqbhkilzh2aisna32q29015hgx-pass-audit-1.2.drv'.
┣━ Dependency Graph showing 5 of 24 roots:
┃ ✔ home-configuration-reference-manpage
┃ ✔ other.pam
┃    ┌─ ✔ ocaml5.3.0-lsp-1.22.0 ⏱ 5s
┃ ┌─ ✔ ocaml5.3.0-ocaml-lsp-server-1.22.0 ⏱ 6s
┃ ✔ helix-wrapped-25.01.1
┃ ⚠ pass-audit-1.2 failed with exit code 1 after ⏱ 2s in installCheckPhase
┃ ⏵ passff-1.22.1.xpi
┣━━━ Builds
┗━ ∑ ⏵ 1 │ ✔ 44 │ ⏸ 0 │ ⚠ Exited after 1 build failures at 12:27:05 after 4m15s
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.8.0-54-generic, Ubuntu, 24.04.2 LTS (Noble Numbat), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.10`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`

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
GitHub: https://github.com/NixOS/nixpkgs/issues/401097
