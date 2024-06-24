From: "theCapypara" <theCapypara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: pythonPackages.cffi on x86_64-darwin
Date: Mon, 24 Jun 2024 14:48:20 +0000
Message-ID: <322191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/322191
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build *cffi* (from 24.05, but unstable is the same at the moment) on x86_64-darwin (macOS 13.6.6)

### Build log
```
building '/nix/store/1rbs81pi4axxxpj64lvc9x6vdwkp4q7i-python3.11-cffi-1.16.0.drv'...
error: builder for '/nix/store/1rbs81pi4axxxpj64lvc9x6vdwkp4q7i-python3.11-cffi-1.16.0.drv' failed with exit code 1;
              last 25 log lines:
              >      /nix/store/jnc0a7fgq1k8zgflgjkmkijghkmps6ha-python3.11-pytest-8.1.1/lib/python3.11/site-packages/_pytest/unraisableexception.py:80: PytestUnraisableExceptionWarning: Exception ignored from cffi callback <function TestNewFFI1.test_callback_decorator.<locals>.cb at 0x104d3ef20>, trying to convert the result back to C: None
              >
              >      Traceback (most recent call last):
              >          File "/private/tmp/nix-build-python3.11-cffi-1.16.0.drv-0/cffi-1.16.0/testing/cffi1/test_new_ffi_1.py", line 1341, in test_callback_decorator
              >              assert cb((1 << (sz*8-1)) - 1, -10) == 42
              >      OverflowError: int too big to convert
              >
              >          warnings.warn(pytest.PytestUnraisableExceptionWarning(msg))
              >
              > testing/cffi1/test_recompiler.py::test_macro_var_callback
              >      /nix/store/jnc0a7fgq1k8zgflgjkmkijghkmps6ha-python3.11-pytest-8.1.1/lib/python3.11/site-packages/_pytest/unraisableexception.py:80: PytestUnraisableExceptionWarning: Exception ignored from cffi callback <function test_macro_var_callback.<locals>.get_my_value at 0x105a15580>, trying to convert the result back to C: None
              >
              >      Traceback (most recent call last):
              >          File "/nix/store/jnc0a7fgq1k8zgflgjkmkijghkmps6ha-python3.11-pytest-8.1.1/lib/python3.11/site-packages/_pytest/python_api.py", line 960, in raises
              >              func(*args[1:], **kwargs)
              >      TypeError: initializer for ctype 'int *' must be a cdata pointer, not str
              >
              >          warnings.warn(pytest.PytestUnraisableExceptionWarning(msg))
              >
              > -- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
              > =========================== short test summary info ============================
              > FAILED testing/cffi1/test_verify1.py::test_enum_usage - cffi.VerificationError: CompileError: command '/nix/store/h0a61pim6lj25qnnw...
              > FAILED testing/cffi1/test_verify1.py::test_named_pointer_as_argument - cffi.VerificationError: CompileError: command '/nix/store/h0a61pim6lj25qnnw...
              > = 2 failed, 1888 passed, 150 skipped, 4 xfailed, 11 warnings in 366.64s (0:06:06) =
```
### Additional context

The Mac is an emulated system in KVM/QEMU, in case that is somehow relevant.

### Notify maintainers

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
marco@Marcos-iMac-Pro all % nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-darwin"`
 - host os: `Darwin 22.6.0, macOS 10.16`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.23.0`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/322191
