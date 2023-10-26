From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python3.11-azure-cli
Date: Thu, 26 Oct 2023 05:24:21 +0000
Message-ID: <263510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/263510
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build azure-cli

### Build log
```
error: builder for '/nix/store/qbk4jfwi7gyhfy5qdynwl52fsgh3flnm-python3.11-azure-cli-core-2.53.0.drv' failed with exit code 1;
       last 50 log lines:
       > azure/cli/core/tests/test_aaz_operation.py:402
       >   /build/azure-cli-2.53.0-src/src/azure-cli-core/azure/cli/core/tests/test_aaz_operation.py:402: DeprecationWarning: invalid escape sequence '\['
       >     with self.assertRaisesRegex(InvalidArgumentValueError, "Couldn't find 'o' in 'l\[0\]'. Available options: \['p', 's'\]"):
       >
       > azure/cli/core/tests/test_aaz_operation.py:444
       >   /build/azure-cli-2.53.0-src/src/azure-cli-core/azure/cli/core/tests/test_aaz_operation.py:444: DeprecationWarning: invalid escape sequence '\['
       >     with self.assertRaisesRegex(InvalidArgumentValueError, "Couldn't find 't' in 'l\[1\]'. Available options: \['p', 's'\]"):
       >
       > azure/cli/core/tests/test_aaz_operation.py:464
       >   /build/azure-cli-2.53.0-src/src/azure-cli-core/azure/cli/core/tests/test_aaz_operation.py:464: DeprecationWarning: invalid escape sequence '\('
       >     with self.assertRaisesRegex(InvalidArgumentValueError, "Expect <class 'str'>, got 3 \(<class 'int'>\)"):
       >
       > azure/cli/core/tests/test_aaz_operation.py:484
       >   /build/azure-cli-2.53.0-src/src/azure-cli-core/azure/cli/core/tests/test_aaz_operation.py:484: DeprecationWarning: invalid escape sequence '\['
       >     with self.assertRaisesRegex(InvalidArgumentValueError, "Couldn't find '\[10\]' in 'd'. Available options: \['a', 'b', 'c'\]"):
       >
       > azure/cli/core/tests/test_aaz_operation.py:495
       >   /build/azure-cli-2.53.0-src/src/azure-cli-core/azure/cli/core/tests/test_aaz_operation.py:495: DeprecationWarning: invalid escape sequence '\('
       >     with self.assertRaisesRegex(InvalidArgumentValueError, "Expect <class 'int'>, got a \(<class 'str'>\)"):
       >
       > azure/cli/core/extension/__init__.py:11
       >   /build/azure-cli-2.53.0-src/src/azure-cli-core/azure/cli/core/extension/__init__.py:11: DeprecationWarning: The distutils package is deprecated and slated for removal in Python 3.12. Use setuptools or check PEP 632 for potential alternatives
       >     from distutils.sysconfig import get_python_lib  # pylint: disable=deprecated-module
       >
       > azure/cli/core/extension/__init__.py:11
       >   /build/azure-cli-2.53.0-src/src/azure-cli-core/azure/cli/core/extension/__init__.py:11: DeprecationWarning: The distutils.sysconfig module is deprecated, use sysconfig instead
       >     from distutils.sysconfig import get_python_lib  # pylint: disable=deprecated-module
       >
       > azure/cli/core/tests/test_help_loaders.py:13
       >   /build/azure-cli-2.53.0-src/src/azure-cli-core/azure/cli/core/tests/test_help_loaders.py:13: PytestCollectionWarning: cannot collect test class 'TestCommandLoader' because it has a __init__ constructor (from: azure/cli/core/tests/test_help_loaders.py)
       >     class TestCommandLoader(AzCommandsLoader):
       >
       > azure/cli/core/tests/test_application.py::TestApplication::test_client_request_id_is_refreshed_after_execution
       >   /build/azure-cli-2.53.0-src/src/azure-cli-core/azure/cli/core/tests/test_application.py:56: DeprecationWarning: Please use assertNotEqual instead.
       >     self.assertNotEquals(old_id, cli.data['headers']['x-ms-client-request-id'])
       >
       > azure/cli/core/tests/test_application.py::TestApplication::test_client_request_id_is_refreshed_correctly
       >   /build/azure-cli-2.53.0-src/src/azure-cli-core/azure/cli/core/tests/test_application.py:35: DeprecationWarning: Please use assertNotEqual instead.
       >     self.assertNotEquals(old_id, cli.data['headers']['x-ms-client-request-id'])
       >
       > azure/cli/core/tests/test_command_registration.py: 10 warnings
       >   /nix/store/ffll6glz3gwx342z0ch8wx30p5cnqz1z-python3-3.11.5/lib/python3.11/unittest/case.py:1176: DeprecationWarning: assertDictContainsSubset is deprecated
       >     warnings.warn('assertDictContainsSubset is deprecated',
       >
       > -- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
       > =========================== short test summary info ============================
       > FAILED azure/cli/core/tests/test_command_registration.py::TestCommandRegistration::test_command_index - AttributeError: <MagicMock id='140737265805712'> does not have the attribut...
       > FAILED azure/cli/core/tests/test_command_registration.py::TestCommandRegistration::test_command_index_always_loaded_extensions - AssertionError: [] != 'FAKE_HANDLER'
       > FAILED azure/cli/core/tests/test_parser.py::TestParser::test_parser_error_spellchecker - AssertionError: 0 != 5
       > =========== 3 failed, 237 passed, 3 deselected, 22 warnings in 6.15s ===========
       For full logs, run 'nix log /nix/store/qbk4jfwi7gyhfy5qdynwl52fsgh3flnm-python3.11-azure-cli-core-2.53.0.drv'.
error: 1 dependencies of derivation '/nix/store/2fnf2n69hxkair57l0jm4fjxlsbn3s4a-python3.11-azure-cli-2.53.0.drv' failed to build

```
### Additional context

Add any other context about the problem here.

### Notify maintainers

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
🔨 Welcome to khanelinix
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.90.1-microsoft-standard-WSL2, NixOS, 23.11 (Tapir), 23.11.20231019.7c9cc5a`
 - multi-user?: `yes`
 - sandbox: `relaxed`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/etc/nix/inputs/nixpkgs`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/263510
