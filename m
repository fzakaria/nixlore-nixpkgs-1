From: "zilti" <zilti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python3.11-trustme-1.2.0
Date: Mon, 30 Dec 2024 11:21:42 +0000
Message-ID: <369359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/369359
X-GitHub-Login: zilti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Steps To Reproduce

Steps to reproduce the behavior:

1. build python3.11-trustme-1.2.0

## Build log

Build Log
```
warning: The interpretation of store paths arguments ending in `.drv` recently changed. If this command is now failing try again with '/nix/store/pizkqfp3cwnapg3h2gh6d06zdk1pmcl0-python3.11-trustme-1.2.0.drv^*'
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
unpacking source archive /nix/store/ff8in0w086xdxbagd4v3h3g4fq2yk6qn-trustme-1.2.0.tar.gz
source root is trustme-1.2.0
setting SOURCE_DATE_EPOCH to timestamp 1580601600 of file trustme-1.2.0/tests/test_trustme.py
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
* Getting build dependencies for wheel...
* Building wheel...
Successfully built trustme-1.2.0-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { "action": "setPhase", "phase": "pythonRuntimeDepsCheckHook" }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for trustme-1.2.0-py3-none-any.whl
Finished executing pythonRuntimeDepsCheck
Running phase: installPhase
@nix { "action": "setPhase", "phase": "installPhase" }
Executing pypaInstallPhase
Successfully installed trustme-1.2.0-py3-none-any.whl
Finished executing pypaInstallPhase
Running phase: pythonOutputDistPhase
@nix { "action": "setPhase", "phase": "pythonOutputDistPhase" }
Executing pythonOutputDistPhase
Finished executing pythonOutputDistPhase
Running phase: fixupPhase
@nix { "action": "setPhase", "phase": "fixupPhase" }
shrinking RPATHs of ELF executables and libraries in /nix/store/2d26js08hhzqgzdddbzm1qyyq0phgalj-python3.11-trustme-1.2.0
checking for references to /build/ in /nix/store/2d26js08hhzqgzdddbzm1qyyq0phgalj-python3.11-trustme-1.2.0...
patching script interpreter paths in /nix/store/2d26js08hhzqgzdddbzm1qyyq0phgalj-python3.11-trustme-1.2.0
stripping (with command strip and flags -S -p) in  /nix/store/2d26js08hhzqgzdddbzm1qyyq0phgalj-python3.11-trustme-1.2.0/lib
shrinking RPATHs of ELF executables and libraries in /nix/store/a9hsrrrc4ijp46k76zs8c5y4j8j76g55-python3.11-trustme-1.2.0-dist
checking for references to /build/ in /nix/store/a9hsrrrc4ijp46k76zs8c5y4j8j76g55-python3.11-trustme-1.2.0-dist...
patching script interpreter paths in /nix/store/a9hsrrrc4ijp46k76zs8c5y4j8j76g55-python3.11-trustme-1.2.0-dist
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
Check whether the following modules can be imported: trustme
Running phase: pytestCheckPhase
@nix { "action": "setPhase", "phase": "pytestCheckPhase" }
Executing pytestCheckPhase
============================= test session starts ==============================
platform linux -- Python 3.11.11, pytest-8.3.3, pluggy-1.5.0
rootdir: /build/trustme-1.2.0
configfile: pyproject.toml
plugins: flaky-3.8.1
collecting ... ^Mcollected 28 items                                                             

tests/test_cli.py ..........                                             [ 35%]
tests/test_trustme.py FF..FF............                                 [100%]

=================================== FAILURES ===================================
_________________________ test_basics[KeyType.RSA-RSA] _________________________

key_type = <KeyType.RSA: 0>, expected_key_header = b'RSA'

    @pytest.mark.parametrize(
        "key_type,expected_key_header", [(KeyType.RSA, b"RSA"), (KeyType.ECDSA, b"EC")]
    )
    def test_basics(key_type: KeyType, expected_key_header: bytes) -> None:
        ca = CA(key_type=key_type)
    
        today = datetime.datetime.now(datetime.timezone.utc)
    
        assert (
            b"BEGIN " + expected_key_header + b" PRIVATE KEY" in ca.private_key_pem.bytes()
        )
        assert b"BEGIN CERTIFICATE" in ca.cert_pem.bytes()
    
        private_key = load_pem_private_key(ca.private_key_pem.bytes(), password=None)
    
        ca_cert = x509.load_pem_x509_certificate(ca.cert_pem.bytes())
>       assert ca_cert.not_valid_before_utc <= today <= ca_cert.not_valid_after_utc
E       AttributeError: 'builtins.Certificate' object has no attribute 'not_valid_before_utc'

tests/test_trustme.py:84: AttributeError
________________________ test_basics[KeyType.ECDSA-EC] _________________________

key_type = <KeyType.ECDSA: 1>, expected_key_header = b'EC'

    @pytest.mark.parametrize(
        "key_type,expected_key_header", [(KeyType.RSA, b"RSA"), (KeyType.ECDSA, b"EC")]
    )
    def test_basics(key_type: KeyType, expected_key_header: bytes) -> None:
        ca = CA(key_type=key_type)
    
        today = datetime.datetime.now(datetime.timezone.utc)
    
        assert (
            b"BEGIN " + expected_key_header + b" PRIVATE KEY" in ca.private_key_pem.bytes()
        )
        assert b"BEGIN CERTIFICATE" in ca.cert_pem.bytes()
    
        private_key = load_pem_private_key(ca.private_key_pem.bytes(), password=None)
    
        ca_cert = x509.load_pem_x509_certificate(ca.cert_pem.bytes())
>       assert ca_cert.not_valid_before_utc <= today <= ca_cert.not_valid_after_utc
E       AttributeError: 'builtins.Certificate' object has no attribute 'not_valid_before_utc'

tests/test_trustme.py:84: AttributeError
_______________________ test_issue_cert_custom_not_after _______________________

    def test_issue_cert_custom_not_after() -> None:
        now = datetime.datetime.now()
        expires = datetime.datetime(2025, 12, 1, 8, 10, 10)
        ca = CA()
    
        leaf_cert = ca.issue_cert(
            "example.org",
            organization_name="python-trio",
            organization_unit_name="trustme",
            not_after=expires,
        )
    
        cert = x509.load_pem_x509_certificate(leaf_cert.cert_chain_pems[0].bytes())
    
        for t in ["year", "month", "day", "hour", "minute", "second"]:
>           assert getattr(cert.not_valid_after_utc, t) == getattr(expires, t)
E           AttributeError: 'builtins.Certificate' object has no attribute 'not_valid_after_utc'

tests/test_trustme.py:169: AttributeError
______________________ test_issue_cert_custom_not_before _______________________

    def test_issue_cert_custom_not_before() -> None:
        not_before = datetime.datetime(2027, 7, 5, 17, 15, 30)
        ca = CA()
    
        leaf_cert = ca.issue_cert(
            "example.org",
            organization_name="python-trio",
            organization_unit_name="trustme",
            not_before=not_before,
        )
    
        cert = x509.load_pem_x509_certificate(leaf_cert.cert_chain_pems[0].bytes())
    
        for t in ["year", "month", "day", "hour", "minute", "second"]:
>           assert getattr(cert.not_valid_before_utc, t) == getattr(not_before, t)
E           AttributeError: 'builtins.Certificate' object has no attribute 'not_valid_before_utc'

tests/test_trustme.py:186: AttributeError
=========================== short test summary info ============================
FAILED tests/test_trustme.py::test_basics[KeyType.RSA-RSA] - AttributeError: 'builtins.Certificate' object has no attribute 'not_valid_b...
FAILED tests/test_trustme.py::test_basics[KeyType.ECDSA-EC] - AttributeError: 'builtins.Certificate' object has no attribute 'not_valid_b...
FAILED tests/test_trustme.py::test_issue_cert_custom_not_after - AttributeError: 'builtins.Certificate' object has no attribute 'not_valid_a...
FAILED tests/test_trustme.py::test_issue_cert_custom_not_before - AttributeError: 'builtins.Certificate' object has no attribute 'not_valid_b...
========================= 4 failed, 24 passed in 1.03s =========================
```
## Additional context

None

## Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.64, NixOS, 25.05 (Warbler), 25.05.20241211.5d67ea6`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.10`
 - channels(root): `"nixos-24.05"`
 - nixpkgs: `/nix/store/rhn4fkh7hqjlqs9j6naaq623qpl62yz0-source`

## Notify maintainers

@catern

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/369359
