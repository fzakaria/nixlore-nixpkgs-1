From: "tomerleib" <tomerleib@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python312-msal-extentions: fails to install on aarch-darwin
Date: Tue, 11 Feb 2025 13:58:55 +0000
Message-ID: <381170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/381170
X-GitHub-Login: tomerleib
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Describe the bug

The package cannot be installed on Macbook Pro; it is also blocking the installation of `azure-cli` since it depends on this package.
The error indicates a Keychain error.

### Steps to reproduce

Run `nix-shell -p python312Packages.msal-extensions` and it will fail.

### Expected behaviour

The package will be installed and pass the tests

### Screenshots

_No response_

### Relevant log output
```console
Sourcing python-remove-tests-dir-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing python-remove-bin-bytecode-hook.sh
Sourcing pypa-build-hook
Using pypaBuildPhase
Sourcing python-runtime-deps-check-hook
Using pythonRuntimeDepsCheckHook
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
unpacking source archive /nix/store/np8p0pjhhw14mjcipj117sdszv3gymvk-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file "source/tox.ini"
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
[1m* Getting build dependencies for wheel...[0m
/nix/store/c2lcbphqzijh2qp4i7hl479qyx1hd36z-python3.12-setuptools-75.8.0/lib/python3.12/site-packages/setuptools/_distutils/dist.py:270: UserWarning: Unknown distribution option: 'tests_require'
  warnings.warn(msg)
running egg_info
creating msal_extensions.egg-info
writing msal_extensions.egg-info/PKG-INFO
writing dependency_links to msal_extensions.egg-info/dependency_links.txt
writing requirements to msal_extensions.egg-info/requires.txt
writing top-level names to msal_extensions.egg-info/top_level.txt
writing manifest file 'msal_extensions.egg-info/SOURCES.txt'
reading manifest file 'msal_extensions.egg-info/SOURCES.txt'
adding license file 'LICENSE'
writing manifest file 'msal_extensions.egg-info/SOURCES.txt'
[1m* Building wheel...[0m
/nix/store/c2lcbphqzijh2qp4i7hl479qyx1hd36z-python3.12-setuptools-75.8.0/lib/python3.12/site-packages/setuptools/_distutils/dist.py:270: UserWarning: Unknown distribution option: 'tests_require'
  warnings.warn(msg)
running bdist_wheel
running build
running build_py
creating build/lib/msal_extensions
copying msal_extensions/persistence.py -> build/lib/msal_extensions
copying msal_extensions/token_cache.py -> build/lib/msal_extensions
copying msal_extensions/__init__.py -> build/lib/msal_extensions
copying msal_extensions/windows.py -> build/lib/msal_extensions
copying msal_extensions/cache_lock.py -> build/lib/msal_extensions
copying msal_extensions/libsecret.py -> build/lib/msal_extensions
copying msal_extensions/osx.py -> build/lib/msal_extensions
installing to build/bdist.macosx-11.3-arm64/wheel
running install
running install_lib
creating build/bdist.macosx-11.3-arm64/wheel
creating build/bdist.macosx-11.3-arm64/wheel/msal_extensions
copying build/lib/msal_extensions/persistence.py -> build/bdist.macosx-11.3-arm64/wheel/./msal_extensions
copying build/lib/msal_extensions/token_cache.py -> build/bdist.macosx-11.3-arm64/wheel/./msal_extensions
copying build/lib/msal_extensions/__init__.py -> build/bdist.macosx-11.3-arm64/wheel/./msal_extensions
copying build/lib/msal_extensions/windows.py -> build/bdist.macosx-11.3-arm64/wheel/./msal_extensions
copying build/lib/msal_extensions/cache_lock.py -> build/bdist.macosx-11.3-arm64/wheel/./msal_extensions
copying build/lib/msal_extensions/libsecret.py -> build/bdist.macosx-11.3-arm64/wheel/./msal_extensions
copying build/lib/msal_extensions/osx.py -> build/bdist.macosx-11.3-arm64/wheel/./msal_extensions
running install_egg_info
running egg_info
writing msal_extensions.egg-info/PKG-INFO
writing dependency_links to msal_extensions.egg-info/dependency_links.txt
writing requirements to msal_extensions.egg-info/requires.txt
writing top-level names to msal_extensions.egg-info/top_level.txt
reading manifest file 'msal_extensions.egg-info/SOURCES.txt'
adding license file 'LICENSE'
writing manifest file 'msal_extensions.egg-info/SOURCES.txt'
Copying msal_extensions.egg-info to build/bdist.macosx-11.3-arm64/wheel/./msal_extensions-1.2.0-py3.12.egg-info
running install_scripts
creating build/bdist.macosx-11.3-arm64/wheel/msal_extensions-1.2.0.dist-info/WHEEL
creating '/private/tmp/nix-build-python3.12-msal-extensions-1.2.0.drv-0/source/dist/.tmp-fefb23c6/msal_extensions-1.2.0-py3-none-any.whl' and adding 'build/bdist.macosx-11.3-arm64/wheel' to it
adding 'msal_extensions/__init__.py'
adding 'msal_extensions/cache_lock.py'
adding 'msal_extensions/libsecret.py'
adding 'msal_extensions/osx.py'
adding 'msal_extensions/persistence.py'
adding 'msal_extensions/token_cache.py'
adding 'msal_extensions/windows.py'
adding 'msal_extensions-1.2.0.dist-info/LICENSE'
adding 'msal_extensions-1.2.0.dist-info/METADATA'
adding 'msal_extensions-1.2.0.dist-info/WHEEL'
adding 'msal_extensions-1.2.0.dist-info/top_level.txt'
adding 'msal_extensions-1.2.0.dist-info/RECORD'
removing build/bdist.macosx-11.3-arm64/wheel
[1m[92mSuccessfully built [4mmsal_extensions-1.2.0-py3-none-any.whl[0m[1m[92m[0m
Finished creating a wheel...
/private/tmp/nix-build-python3.12-msal-extensions-1.2.0.drv-0/source/dist /private/tmp/nix-build-python3.12-msal-extensions-1.2.0.drv-0/source
Unpacking to: unpacked/msal_extensions-1.2.0...OK
Repacking wheel as ./msal_extensions-1.2.0-py3-none-any.whl...OK
/private/tmp/nix-build-python3.12-msal-extensions-1.2.0.drv-0/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { "action": "setPhase", "phase": "pythonRuntimeDepsCheckHook" }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for msal_extensions-1.2.0-py3-none-any.whl
Finished executing pythonRuntimeDepsCheck
Running phase: installPhase
@nix { "action": "setPhase", "phase": "installPhase" }
Executing pypaInstallPhase
Successfully installed msal_extensions-1.2.0-py3-none-any.whl
Finished executing pypaInstallPhase
Running phase: pythonOutputDistPhase
@nix { "action": "setPhase", "phase": "pythonOutputDistPhase" }
Executing pythonOutputDistPhase
Finished executing pythonOutputDistPhase
Running phase: fixupPhase
@nix { "action": "setPhase", "phase": "fixupPhase" }
checking for references to /private/tmp/nix-build-python3.12-msal-extensions-1.2.0.drv-0/ in /nix/store/rjvj19ggvgd2qm3shsskgwf9lgic8125-python3.12-msal-extensions-1.2.0...
patching script interpreter paths in /nix/store/rjvj19ggvgd2qm3shsskgwf9lgic8125-python3.12-msal-extensions-1.2.0
stripping (with command strip and flags -S) in  /nix/store/rjvj19ggvgd2qm3shsskgwf9lgic8125-python3.12-msal-extensions-1.2.0/lib
checking for references to /private/tmp/nix-build-python3.12-msal-extensions-1.2.0.drv-0/ in /nix/store/bqq994s8c812s7w22islvc8ab2vym92z-python3.12-msal-extensions-1.2.0-dist...
patching script interpreter paths in /nix/store/bqq994s8c812s7w22islvc8ab2vym92z-python3.12-msal-extensions-1.2.0-dist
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
Check whether the following modules can be imported: msal_extensions
Running phase: pytestCheckPhase
@nix { "action": "setPhase", "phase": "pytestCheckPhase" }
Executing pytestCheckPhase
pytest flags: -m pytest -k not\ test_token_cache_roundtrip_with_persistence_builder\ and\ not\ test_libsecret_persistence\ and\ not\ test_nonexistent_libsecret_persistence
[1m============================= test session starts ==============================[0m
platform darwin -- Python 3.12.8, pytest-8.3.4, pluggy-1.5.0
rootdir: /private/tmp/nix-build-python3.12-msal-extensions-1.2.0.drv-0/source
[1mcollecting ... [0m[1m
collected 17 items / 3 deselected / 1 skipped / 14 selected                    [0m

tests/test_agnostic_backend.py [33ms[0m[32m.[0m[33m                                        [ 14%][0m
tests/test_cache_lock_file_perf.py [32m.[0m[32m.[0m[32m.[0m[33m                                   [ 35%][0m
tests/test_crossplatlock.py [32m.[0m[33m                                            [ 42%][0m
tests/test_macos_backend.py [31mF[0m[33ms[0m[31m                                           [ 57%][0m
tests/test_persistence.py [32m.[0m[32m.[0m[33ms[0m[33ms[0m[31mF[0m[32m.[0m[31m                                         [100%][0m

=================================== FAILURES ===================================
[31m[1m___________________________ test_keychain_roundtrip ____________________________[0m

    def test_keychain_roundtrip():
        with Keychain() as subject:
            location, account = "msal_extension_test1", "test_account1"
            want = uuid.uuid4().hex
>           subject.set_generic_password(location, account, want)

[1m[31mtests/test_macos_backend.py[0m:21: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

self = <msal_extensions.osx.Keychain object at 0x1069dce60>
service = b'msal_extension_test1', account_name = b'test_account1'
value = b'5781bbccd377465b872a1f259e1d8562'

    def set_generic_password(self, service, account_name, value):
        # type: (str, str, str) -> None
        """Associate a password with a given service and account.
    
        :param service: The service to associate this password with.
        :param account_name: The account to associate this password with.
        :param value: The string that should be used as the password.
        """
        service = service.encode('utf-8')
        account_name = account_name.encode('utf-8')
        value = value.encode('utf-8')
    
        entry = _ctypes.c_void_p()
        find_exit_status = _SECURITY_KEYCHAIN_FIND_GENERIC_PASSWORD(
            self._ref,
            len(service),
            service,
            len(account_name),
            account_name,
            None,
            None,
            entry,
        )
    
        if not find_exit_status:
            modify_exit_status = _SECURITY_KEYCHAIN_ITEM_MODIFY_ATTRIBUTES_AND_DATA(
                entry,
                None,
                len(value),
                value,
            )
            if modify_exit_status:
                raise KeychainError(exit_status=modify_exit_status)
    
        elif find_exit_status == KeychainError.ITEM_NOT_FOUND:
            add_exit_status = _SECURITY_KEYCHAIN_ADD_GENERIC_PASSWORD(
                self._ref,
                len(service),
                service,
                len(account_name),
                account_name,
                len(value),
                value,
                None
            )
    
            if add_exit_status:
>               raise KeychainError(exit_status=add_exit_status)
[1m[31mE               msal_extensions.osx.KeychainError[0m

[1m[31mmsal_extensions/osx.py[0m:230: KeychainError
[31m[1m__________________________ test_keychain_persistence ___________________________[0m

temp_location = '/private/tmp/nix-build-python3.12-msal-extensions-1.2.0.drv-0/test_persistence_roundtrip0l336t2s/persistence.bin'

    @pytest.mark.skipif(
        not sys.platform.startswith('darwin'),
        reason="Requires OSX.")
    def test_keychain_persistence(temp_location):
>       _test_persistence_roundtrip(KeychainPersistence(temp_location))

[1m[31mtests/test_persistence.py[0m:69: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 
[1m[31mtests/test_persistence.py[0m:32: in _test_persistence_roundtrip
    persistence.save(payload)
[1m[31mmsal_extensions/persistence.py[0m:268: in save
    locker.set_generic_password(
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

self = <msal_extensions.osx.Keychain object at 0x106a248f0>
service = b'msal-extensions'
account_name = b'212e8580f17c9ca9ce78407377d2e6967b2dab20cde9480d8afd2ff117e32f04'
value = b'arbitrary content'

    def set_generic_password(self, service, account_name, value):
        # type: (str, str, str) -> None
        """Associate a password with a given service and account.
    
        :param service: The service to associate this password with.
        :param account_name: The account to associate this password with.
        :param value: The string that should be used as the password.
        """
        service = service.encode('utf-8')
        account_name = account_name.encode('utf-8')
        value = value.encode('utf-8')
    
        entry = _ctypes.c_void_p()
        find_exit_status = _SECURITY_KEYCHAIN_FIND_GENERIC_PASSWORD(
            self._ref,
            len(service),
            service,
            len(account_name),
            account_name,
            None,
            None,
            entry,
        )
    
        if not find_exit_status:
            modify_exit_status = _SECURITY_KEYCHAIN_ITEM_MODIFY_ATTRIBUTES_AND_DATA(
                entry,
                None,
                len(value),
                value,
            )
            if modify_exit_status:
                raise KeychainError(exit_status=modify_exit_status)
    
        elif find_exit_status == KeychainError.ITEM_NOT_FOUND:
            add_exit_status = _SECURITY_KEYCHAIN_ADD_GENERIC_PASSWORD(
                self._ref,
                len(service),
                service,
                len(account_name),
                account_name,
                len(value),
                value,
                None
            )
    
            if add_exit_status:
>               raise KeychainError(exit_status=add_exit_status)
[1m[31mE               msal_extensions.osx.KeychainError[0m

[1m[31mmsal_extensions/osx.py[0m:230: KeychainError
[33m=============================== warnings summary ===============================[0m
tests/test_agnostic_backend.py::test_file_not_found_error_is_not_raised
  /nix/store/rdmfxrkvwqn22327c6mqs280sck620fm-python3.12-msal-1.31.1/lib/python3.12/site-packages/msal/token_cache.py:164: DeprecationWarning: Use list(search(...)) instead to explicitly get a list.
    warnings.warn(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
[36m[1m=========================== short test summary info ============================[0m
[31mFAILED[0m tests/test_macos_backend.py::[1mtest_keychain_roundtrip[0m - msal_extensions.osx.KeychainError
[31mFAILED[0m tests/test_persistence.py::[1mtest_keychain_persistence[0m - msal_extensions.osx.KeychainError
[31m======= [31m[1m2 failed[0m, [32m8 passed[0m, [33m5 skipped[0m, [33m3 deselected[0m, [33m1 warning[0m[31m in 16.03s[0m[31m =======[0m
```
### Additional context

_No response_

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.3.0, macOS 15.3`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.26.1`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/yqlf9nmfxzpy4p0pzzqd8rs1xvmmxg0s-nixpkgs/nixpkgs`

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
GitHub: https://github.com/NixOS/nixpkgs/issues/381170
