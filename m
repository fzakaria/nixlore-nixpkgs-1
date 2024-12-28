From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python311Packages.trustme @ 1.2.0 when built as a prerequisite to ceph @19.2.0
Date: Sat, 28 Dec 2024 20:46:06 +0000
Message-ID: <368921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368921
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Steps To Reproduce

Steps to reproduce the behavior:

1. `nix-build -A ceph`
2. Building `python311Packages.trustme` in the test phase (`AttributeError` where certs are missing certain fields due to how `ceph` pins an early build of `cryptography`.)

## Build log

Build Log
```
 nix-build -A ceph                         
these 31 derivations will be built:
  /nix/store/pizkqfp3cwnapg3h2gh6d06zdk1pmcl0-python3.11-trustme-1.2.0.drv
  /nix/store/yr6r0q6gy2rm2pnid66wwljvx92iibfz-python3.11-trio-0.27.0.drv
  /nix/store/ih7spq1p5hsn241xmk5siisj4mn0yfrv-python3.11-pytest-trio-0.8.0.drv
  /nix/store/1hh5s08lyrvrq02aak2f7r4j5wx42f87-python3.11-trio-websocket-0.11.1.drv
  /nix/store/sl2iznl5y1z2yfh2h44c3xdd34kpcmg7-python3.11-requests-toolbelt-1.0.0.drv
  /nix/store/3f7pid4gzy9mqi6jndflzcyb1xgg2y28-python3.11-cheroot-10.0.1.drv
  /nix/store/5i3ms3705wrklq24j4amr2alrmvn2dbf-python3.11-anyio-4.6.2.drv
  /nix/store/kl8xyd0vwlg4pdpvjcgbv3462pc9sp71-python3.11-watchfiles-0.24.0.drv
  /nix/store/i2ws729dc1kfvhvqp9l943krwf913iww-python3.11-httpcore-1.0.6.drv
  /nix/store/ld6396vvda7w5458qi3w1m71nqfchkxy-python3.11-httpx-0.27.2.drv
  /nix/store/pxyfpcxzszks3k67d0mwyjphcmg1g5al-python3.11-starlette-0.41.2.drv
  /nix/store/fnlky5psacfbdsln6lnvmr087k8ghj3j-python3.11-sphinx-autobuild-2024.09.19.drv
  /nix/store/rrp4f0d81jw2pm247wpqqap7c5dvlz9p-python3.11-aiohappyeyeballs-2.4.4.drv
  /nix/store/vmchjz639nny6ndw3x6ygcl8x7id87ia-python3.11-proxy-py-2.4.8.drv
  /nix/store/s3qifqr9kbnd5270q9vdy3qkgzq17n8k-python3.11-aiohttp-3.11.9.drv
  /nix/store/6pf0f33zgsslnqfs9mnrl1cbqbv113ia-python3.11-aioresponses-0.7.7.drv
  /nix/store/cgihi5442ship5m0nc2r21gnwkn02h1g-python3.11-selenium-4.25.0.drv
  /nix/store/akc8cgbcms4g0gnvw42nbdv09vpj8ch4-python3.11-pook-1.4.3.drv
  /nix/store/ih41x40x2palfkm3429ycryb8imp3yzm-python3.11-fastapi-0.115.6.drv
  /nix/store/hiy46gzcsfaiqaqz4li9g3zcfd62b1xb-python3.11-mocket-3.13.0.drv
  /nix/store/g8c1psyzjcaby241350dh8ywr4z810cy-python3.11-geoip2-4.8.0.drv
  /nix/store/xb1f9ihxyfhpdnd54yf2w6x9gw7j0xg3-python3.11-django-4.2.17.drv
  /nix/store/x2d2wirpgybbwk089cyc5zynngp0iv4f-python3.11-factory-boy-3.3.1.drv
  /nix/store/g7sx4zymnyfkcsfck7ir5lid5f9hda9i-python3.11-pytest-randomly-3.13.0.drv
  /nix/store/r7r08p4ygv5yps0snf5wdys3nijbd7xs-python3.11-httplib2-0.22.0.drv
  /nix/store/7pym8c2ls7fwg1qaca8rsw5981phm8px-python3.11-oauth2client-4.1.3.drv
  /nix/store/v2hp7c3jbszlp0cbqi433nhs3d1rx4yx-python3.11-google-auth-2.36.0.drv
  /nix/store/5d2ism97wl1g48ng5q1vx84zc4x3jygw-python3.11-kubernetes-18.20.0.drv
  /nix/store/g5h8v23jdfkwn183p4h7jph5mpw5m2yz-python3.11-cherrypy-18.10.0.drv
  /nix/store/r3fw785alq1wpw5hga1s3ch9hm1ypffc-python3-3.11.11-env.drv
  /nix/store/g4sf8bavg4c1aa3hzmd8i7hrsghwipkg-ceph-19.2.0.drv
this path will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/2f9vhw9yfwr61w0yg7wxn66zsx26m4mp-maturin-build-hook.sh
building '/nix/store/pizkqfp3cwnapg3h2gh6d06zdk1pmcl0-python3.11-trustme-1.2.0.drv'...
copying path '/nix/store/2f9vhw9yfwr61w0yg7wxn66zsx26m4mp-maturin-build-hook.sh' from 'https://cache.nixos.org'...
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
unpacking source archive /nix/store/ff8in0w086xdxbagd4v3h3g4fq2yk6qn-trustme-1.2.0.tar.gz
source root is trustme-1.2.0
setting SOURCE_DATE_EPOCH to timestamp 1580601600 of file trustme-1.2.0/tests/test_trustme.py
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built trustme-1.2.0-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for trustme-1.2.0-py3-none-any.whl
Finished executing pythonRuntimeDepsCheck
Running phase: installPhase
Executing pypaInstallPhase
Successfully installed trustme-1.2.0-py3-none-any.whl
Finished executing pypaInstallPhase
Running phase: pythonOutputDistPhase
Executing pythonOutputDistPhase
Finished executing pythonOutputDistPhase
Running phase: fixupPhase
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
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
Running phase: pythonRemoveBinBytecodePhase
Running phase: pythonImportsCheckPhase
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: trustme
Running phase: pytestCheckPhase
Executing pytestCheckPhase
============================= test session starts ==============================
platform linux -- Python 3.11.11, pytest-8.3.3, pluggy-1.5.0
rootdir: /build/trustme-1.2.0
configfile: pyproject.toml
plugins: flaky-3.8.1
collected 28 items                                                             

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
========================= 4 failed, 24 passed in 0.74s =========================
error: builder for '/nix/store/pizkqfp3cwnapg3h2gh6d06zdk1pmcl0-python3.11-trustme-1.2.0.drv' failed with exit code 1;
       last 25 log lines:
       >
       >     def test_issue_cert_custom_not_before() -> None:
       >         not_before = datetime.datetime(2027, 7, 5, 17, 15, 30)
       >         ca = CA()
       >
       >         leaf_cert = ca.issue_cert(
       >             "example.org",
       >             organization_name="python-trio",
       >             organization_unit_name="trustme",
       >             not_before=not_before,
       >         )
       >
       >         cert = x509.load_pem_x509_certificate(leaf_cert.cert_chain_pems[0].bytes())
       >
       >         for t in ["year", "month", "day", "hour", "minute", "second"]:
       > >           assert getattr(cert.not_valid_before_utc, t) == getattr(not_before, t)
       > E           AttributeError: 'builtins.Certificate' object has no attribute 'not_valid_before_utc'
       >
       > tests/test_trustme.py:186: AttributeError
       > =========================== short test summary info ============================
       > FAILED tests/test_trustme.py::test_basics[KeyType.RSA-RSA] - AttributeError: 'builtins.Certificate' object has no attribute 'not_valid_b...
       > FAILED tests/test_trustme.py::test_basics[KeyType.ECDSA-EC] - AttributeError: 'builtins.Certificate' object has no attribute 'not_valid_b...
       > FAILED tests/test_trustme.py::test_issue_cert_custom_not_after - AttributeError: 'builtins.Certificate' object has no attribute 'not_valid_a...
       > FAILED tests/test_trustme.py::test_issue_cert_custom_not_before - AttributeError: 'builtins.Certificate' object has no attribute 'not_valid_b...
       > ========================= 4 failed, 24 passed in 0.74s =========================
       For full logs, run 'nix log /nix/store/pizkqfp3cwnapg3h2gh6d06zdk1pmcl0-python3.11-trustme-1.2.0.drv'.
error: 1 dependencies of derivation '/nix/store/s3qifqr9kbnd5270q9vdy3qkgzq17n8k-python3.11-aiohttp-3.11.9.drv' failed to build
error: 1 dependencies of derivation '/nix/store/5i3ms3705wrklq24j4amr2alrmvn2dbf-python3.11-anyio-4.6.2.drv' failed to build
error: 1 dependencies of derivation '/nix/store/ld6396vvda7w5458qi3w1m71nqfchkxy-python3.11-httpx-0.27.2.drv' failed to build
error: 1 dependencies of derivation '/nix/store/sl2iznl5y1z2yfh2h44c3xdd34kpcmg7-python3.11-requests-toolbelt-1.0.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/yr6r0q6gy2rm2pnid66wwljvx92iibfz-python3.11-trio-0.27.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/1hh5s08lyrvrq02aak2f7r4j5wx42f87-python3.11-trio-websocket-0.11.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/3f7pid4gzy9mqi6jndflzcyb1xgg2y28-python3.11-cheroot-10.0.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/v2hp7c3jbszlp0cbqi433nhs3d1rx4yx-python3.11-google-auth-2.36.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/r3fw785alq1wpw5hga1s3ch9hm1ypffc-python3-3.11.11-env.drv' failed to build
error: 1 dependencies of derivation '/nix/store/g4sf8bavg4c1aa3hzmd8i7hrsghwipkg-ceph-19.2.0.drv' failed to build
```
## Additional context

See also: #359723

## Metadata

## Notify maintainers

@mweinelt

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/368921
