From: "dustyhorizon" <dustyhorizon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python3Packages.cryptography
Date: Thu, 19 Dec 2024 03:18:05 +0000
Message-ID: <366410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/366410
X-GitHub-Login: dustyhorizon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Steps To Reproduce

Steps to reproduce the behavior:

0. Start colima with rosetta
1. `docker run -it --rm --platform linux/amd64 nixos/nix:2.24.11`
2. `echo "filter-syscalls = false" >> /etc/nix/nix.conf`
3. `nix --extra-experimental-features "nix-command flakes" build --rebuild 'nixpkgs#python3Packages.cryptography' -L`

## Build log

Build Log
```
python3.12-cryptography> Sourcing python-remove-tests-dir-hook
python3.12-cryptography> Sourcing python-catch-conflicts-hook.sh
python3.12-cryptography> Sourcing python-remove-bin-bytecode-hook.sh
python3.12-cryptography> Sourcing pypa-build-hook
python3.12-cryptography> Using pypaBuildPhase
python3.12-cryptography> Sourcing python-runtime-deps-check-hook
python3.12-cryptography> Using pythonRuntimeDepsCheckHook
python3.12-cryptography> Sourcing pypa-install-hook
python3.12-cryptography> Using pypaInstallPhase
python3.12-cryptography> Sourcing python-imports-check-hook.sh
python3.12-cryptography> Using pythonImportsCheckPhase
python3.12-cryptography> Sourcing python-namespaces-hook
python3.12-cryptography> Sourcing python-catch-conflicts-hook.sh
python3.12-cryptography> Sourcing pytest-check-hook
python3.12-cryptography> Using pytestCheckPhase
python3.12-cryptography> Running phase: unpackPhase
python3.12-cryptography> unpacking source archive /nix/store/y70va5jxsp9iisap0wqp0gcdb14mqvsc-cryptography-43.0.1.tar.gz
python3.12-cryptography> source root is cryptography-43.0.1
python3.12-cryptography> Executing cargoSetupPostUnpackHook
python3.12-cryptography> unpacking source archive /nix/store/6z33kgnmq2srxhzchp2archyk71wsr9g-cryptography-43.0.1-vendor.tar.gz
python3.12-cryptography> Finished cargoSetupPostUnpackHook
python3.12-cryptography> setting SOURCE_DATE_EPOCH to timestamp 1725393234 of file cryptography-43.0.1/tests/x509/verification/test_verification.py
python3.12-cryptography> Running phase: patchPhase
python3.12-cryptography> Executing cargoSetupPostPatchHook
python3.12-cryptography> Validating consistency between /tmp/nix-build-python3.12-cryptography-43.0.1.drv-0/cryptography-43.0.1/src/rust/Cargo.lock and /tmp/nix-build-python3.12-cryptography-43.0.1.drv-0/cryptography-43.0.1-vendor.tar.gz/Cargo.lock
python3.12-cryptography> Finished cargoSetupPostPatchHook
python3.12-cryptography> Running phase: updateAutotoolsGnuConfigScriptsPhase
python3.12-cryptography> Running phase: configurePhase
python3.12-cryptography> no configure script, doing nothing
python3.12-cryptography> Running phase: buildPhase
python3.12-cryptography> Executing maturinBuildHook
python3.12-cryptography> maturinBuildHook flags: --jobs=8 --offline --target x86_64-unknown-linux-gnu --manylinux off --strip --release --out /tmp/nix-build-python3.12-cryptography-43.0.1.drv-0/cryptography-43.0.1/dist
python3.12-cryptography> 📦 Including license file "/tmp/nix-build-python3.12-cryptography-43.0.1.drv-0/cryptography-43.0.1/LICENSE"
python3.12-cryptography> 📦 Including license file "/tmp/nix-build-python3.12-cryptography-43.0.1.drv-0/cryptography-43.0.1/LICENSE.APACHE"
python3.12-cryptography> 📦 Including license file "/tmp/nix-build-python3.12-cryptography-43.0.1.drv-0/cryptography-43.0.1/LICENSE.BSD"
python3.12-cryptography> 🍹 Building a mixed python/rust project
python3.12-cryptography> 🔗 Found pyo3 bindings with abi3 support for Python ≥ 3.7
python3.12-cryptography> 🐍 Not using a specific python interpreter
python3.12-cryptography> 📡 Using build options features, locked from pyproject.toml
python3.12-cryptography>    Compiling target-lexicon v0.12.15
python3.12-cryptography>    Compiling proc-macro2 v1.0.86
python3.12-cryptography>    Compiling unicode-ident v1.0.12
python3.12-cryptography>    Compiling cc v1.1.6
python3.12-cryptography>    Compiling pkg-config v0.3.30
python3.12-cryptography>    Compiling vcpkg v0.2.15
python3.12-cryptography>    Compiling once_cell v1.19.0
python3.12-cryptography>    Compiling libc v0.2.155
python3.12-cryptography>    Compiling cfg-if v1.0.0
python3.12-cryptography>    Compiling autocfg v1.3.0
python3.12-cryptography>    Compiling foreign-types-shared v0.1.1
python3.12-cryptography>    Compiling openssl v0.10.66
python3.12-cryptography>    Compiling heck v0.5.0
python3.12-cryptography>    Compiling openssl-sys v0.9.103
python3.12-cryptography>    Compiling memoffset v0.9.1
python3.12-cryptography>    Compiling foreign-types v0.3.2
python3.12-cryptography>    Compiling bitflags v2.6.0
python3.12-cryptography>    Compiling cryptography-key-parsing v0.1.0 (/tmp/nix-build-python3.12-cryptography-43.0.1.drv-0/cryptography-43.0.1/src/rust/cryptography-key-parsing)
python3.12-cryptography>    Compiling pyo3-build-config v0.22.2
python3.12-cryptography>    Compiling quote v1.0.36
python3.12-cryptography>    Compiling indoc v2.0.5
python3.12-cryptography>    Compiling unindent v0.2.3
python3.12-cryptography>    Compiling cryptography-cffi v0.1.0 (/tmp/nix-build-python3.12-cryptography-43.0.1.drv-0/cryptography-43.0.1/src/rust/cryptography-cffi)
python3.12-cryptography>    Compiling syn v2.0.71
python3.12-cryptography>    Compiling cryptography-openssl v0.1.0 (/tmp/nix-build-python3.12-cryptography-43.0.1.drv-0/cryptography-43.0.1/src/rust/cryptography-openssl)
python3.12-cryptography>    Compiling cryptography-rust v0.1.0 (/tmp/nix-build-python3.12-cryptography-43.0.1.drv-0/cryptography-43.0.1/src/rust)
python3.12-cryptography>    Compiling base64 v0.22.1
python3.12-cryptography>    Compiling self_cell v1.0.4
python3.12-cryptography>    Compiling pem v3.0.4
python3.12-cryptography>    Compiling pyo3-macros-backend v0.22.2
python3.12-cryptography>    Compiling pyo3-ffi v0.22.2
python3.12-cryptography>    Compiling pyo3 v0.22.2
python3.12-cryptography>    Compiling asn1_derive v0.16.2
python3.12-cryptography>    Compiling openssl-macros v0.1.1
python3.12-cryptography>    Compiling asn1 v0.16.2
python3.12-cryptography>    Compiling cryptography-x509 v0.1.0 (/tmp/nix-build-python3.12-cryptography-43.0.1.drv-0/cryptography-43.0.1/src/rust/cryptography-x509)
python3.12-cryptography>    Compiling pyo3-macros v0.22.2
python3.12-cryptography>    Compiling cryptography-x509-verification v0.1.0 (/tmp/nix-build-python3.12-cryptography-43.0.1.drv-0/cryptography-43.0.1/src/rust/cryptography-x509-verification)
python3.12-cryptography>    Compiling cryptography-keepalive v0.1.0 (/tmp/nix-build-python3.12-cryptography-43.0.1.drv-0/cryptography-43.0.1/src/rust/cryptography-keepalive)
python3.12-cryptography>     Finished `release` profile [optimized] target(s) in 38.62s
python3.12-cryptography> 📦 Including files matching "CHANGELOG.rst"
python3.12-cryptography> 📦 Including files matching "CONTRIBUTING.rst"
python3.12-cryptography> 📦 Including files matching "LICENSE"
python3.12-cryptography> 📦 Including files matching "LICENSE.APACHE"
python3.12-cryptography> 📦 Including files matching "LICENSE.BSD"
python3.12-cryptography> 📦 Including files matching "docs/**/*"
python3.12-cryptography> 📦 Including files matching "src/_cffi_src/**/*.py"
python3.12-cryptography> 📦 Including files matching "src/_cffi_src/**/*.c"
python3.12-cryptography> 📦 Including files matching "src/_cffi_src/**/*.h"
python3.12-cryptography> 📦 Including files matching "src/rust/**/Cargo.toml"
python3.12-cryptography> 📦 Including files matching "src/rust/**/Cargo.lock"
python3.12-cryptography> 📦 Including files matching "src/rust/**/*.rs"
python3.12-cryptography> 📦 Including files matching "tests/**/*.py"
python3.12-cryptography> 📦 Built wheel for abi3 Python ≥ 3.7 to /tmp/nix-build-python3.12-cryptography-43.0.1.drv-0/cryptography-43.0.1/dist/cryptography-43.0.1-cp37-abi3-linux_x86_64.whl
python3.12-cryptography> Finished maturinBuildHook
python3.12-cryptography> buildPhase completed in 40 seconds
python3.12-cryptography> Running phase: pythonRuntimeDepsCheckHook
python3.12-cryptography> Executing pythonRuntimeDepsCheck
python3.12-cryptography> Checking runtime dependencies for cryptography-43.0.1-cp37-abi3-linux_x86_64.whl
python3.12-cryptography> Finished executing pythonRuntimeDepsCheck
python3.12-cryptography> Running phase: installPhase
python3.12-cryptography> Executing pypaInstallPhase
python3.12-cryptography> Successfully installed cryptography-43.0.1-cp37-abi3-linux_x86_64.whl
python3.12-cryptography> Finished executing pypaInstallPhase
python3.12-cryptography> Running phase: pythonOutputDistPhase
python3.12-cryptography> Executing pythonOutputDistPhase
python3.12-cryptography> Finished executing pythonOutputDistPhase
python3.12-cryptography> Running phase: fixupPhase
python3.12-cryptography> shrinking RPATHs of ELF executables and libraries in /nix/store/4jl2s0aqzipmdfp5vgfy8gqh0p0a9vh6-python3.12-cryptography-43.0.1
python3.12-cryptography> shrinking /nix/store/4jl2s0aqzipmdfp5vgfy8gqh0p0a9vh6-python3.12-cryptography-43.0.1/lib/python3.12/site-packages/cryptography/hazmat/bindings/_rust.abi3.so
python3.12-cryptography> checking for references to /tmp/nix-build-python3.12-cryptography-43.0.1.drv-0/ in /nix/store/4jl2s0aqzipmdfp5vgfy8gqh0p0a9vh6-python3.12-cryptography-43.0.1...
python3.12-cryptography> patching script interpreter paths in /nix/store/4jl2s0aqzipmdfp5vgfy8gqh0p0a9vh6-python3.12-cryptography-43.0.1
python3.12-cryptography> stripping (with command strip and flags -S -p) in  /nix/store/4jl2s0aqzipmdfp5vgfy8gqh0p0a9vh6-python3.12-cryptography-43.0.1/lib
python3.12-cryptography> shrinking RPATHs of ELF executables and libraries in /nix/store/zcwg28sw88fc0bmhcfijwl8vf8fqyzrg-python3.12-cryptography-43.0.1-dist
python3.12-cryptography> checking for references to /tmp/nix-build-python3.12-cryptography-43.0.1.drv-0/ in /nix/store/zcwg28sw88fc0bmhcfijwl8vf8fqyzrg-python3.12-cryptography-43.0.1-dist...
python3.12-cryptography> patching script interpreter paths in /nix/store/zcwg28sw88fc0bmhcfijwl8vf8fqyzrg-python3.12-cryptography-43.0.1-dist
python3.12-cryptography> Executing pythonRemoveTestsDir
python3.12-cryptography> Finished executing pythonRemoveTestsDir
python3.12-cryptography> Running phase: installCheckPhase
python3.12-cryptography> no Makefile or custom installCheckPhase, doing nothing
python3.12-cryptography> Running phase: pythonCatchConflictsPhase
python3.12-cryptography> Running phase: pythonRemoveBinBytecodePhase
python3.12-cryptography> Running phase: pythonImportsCheckPhase
python3.12-cryptography> Executing pythonImportsCheckPhase
python3.12-cryptography> Running phase: pytestXdistHook
python3.12-cryptography> Running phase: pytestCheckPhase
python3.12-cryptography> Executing pytestCheckPhase
python3.12-cryptography> ============================= test session starts ==============================
python3.12-cryptography> platform linux -- Python 3.12.7, pytest-8.3.3, pluggy-1.5.0
python3.12-cryptography> OpenSSL: OpenSSL 3.3.2 3 Sep 2024
python3.12-cryptography> FIPS Enabled: False
python3.12-cryptography> rootdir: /tmp/nix-build-python3.12-cryptography-43.0.1.drv-0/cryptography-43.0.1
python3.12-cryptography> configfile: pyproject.toml
python3.12-cryptography> plugins: xdist-3.6.1
python3.12-cryptography> 8 workers [3265 items] m
python3.12-cryptography> ........................................................................ [  2%]
python3.12-cryptography> ..........................................ss............................ [  4%]
python3.12-cryptography> ........................................................................ [  6%]
python3.12-cryptography> .......................................s................................ [  8%]
python3.12-cryptography> ........................................................................ [ 11%]
python3.12-cryptography> .................................................ss..................... [ 13%]
python3.12-cryptography> ........................................................................ [ 15%]
python3.12-cryptography> .s...........................................................s.......... [ 17%]
python3.12-cryptography> ..s..................................................................... [ 19%]
python3.12-cryptography> ...s..s................................................................. [ 22%]
python3.12-cryptography> ......................s................................................. [ 24%]
python3.12-cryptography> ........................................................................ [ 26%]
python3.12-cryptography> ........................................................................ [ 28%]
python3.12-cryptography> ........................................................................ [ 30%]
python3.12-cryptography> ..........................................................s............. [ 33%]
python3.12-cryptography> ........................................................................ [ 35%]
python3.12-cryptography> ........................................................................ [ 37%]
python3.12-cryptography> ........................................................................ [ 39%]
python3.12-cryptography> ............s........................................................... [ 41%]
python3.12-cryptography> .................................s...................................... [ 44%]
python3.12-cryptography> ........................................................................ [ 46%]
python3.12-cryptography> ........................................................................ [ 48%]
python3.12-cryptography> ........................................................................ [ 50%]
python3.12-cryptography> ...s.ss................................................................. [ 52%]
python3.12-cryptography> ..................s.................................ssssssssssssssssssss [ 55%]
python3.12-cryptography> ss.ssssssssssssssssssssssssssssssssssssssssssssssss.sssss.ss............ [ 57%]
python3.12-cryptography> ........................................................................ [ 59%]
python3.12-cryptography> ........................................................................ [ 61%]
python3.12-cryptography> ........................................................................ [ 63%]
python3.12-cryptography> ........................................................................ [ 66%]
python3.12-cryptography> ........................................................................ [ 68%]
python3.12-cryptography> ........................................................................ [ 70%]
python3.12-cryptography> ........................................................................ [ 72%]
python3.12-cryptography> ........................................................................ [ 74%]
python3.12-cryptography> ........................................................................ [ 77%]
python3.12-cryptography> ........................................................................ [ 79%]
python3.12-cryptography> ........................................................................ [ 81%]
python3.12-cryptography> ........................................................................ [ 83%]
python3.12-cryptography> ........................................................................ [ 86%]
python3.12-cryptography> ............................................................s........... [ 88%]
python3.12-cryptography> ....................s................................................... [ 90%]
python3.12-cryptography> ......................rosetta error: could not find free space for allocation size 120000051001000
python3.12-cryptography>  .[gw3] node down: Not properly terminated
python3.12-cryptography> F
python3.12-cryptography> replacing crashed worker gw3
python3.12-cryptography> 9 workers [3265 items] .................................................................................s.....................s................s.......sssssssssssssssssssssssssssssssssss...........................................sssssssssssssssssssssssssss                                                                          [100%]
python3.12-cryptography> =================================== FAILURES ===================================
python3.12-cryptography> ____________________ tests/hazmat/primitives/test_scrypt.py ____________________
python3.12-cryptography> [gw3] linux -- Python 3.12.7 /nix/store/zv1kaq7f1q20x62kbjv6pfjygw5jmwl6-python3-3.12.7/bin/python3.12
python3.12-cryptography> worker 'gw3' crashed while running 'tests/hazmat/primitives/test_scrypt.py::TestScrypt::test_scrypt_malloc_failure'
python3.12-cryptography> =========================== short test summary info ============================
python3.12-cryptography> SKIPPED [2] tests/hazmat/backends/test_openssl.py:244: Requires OpenSSL without EVP_PKEY_DHX
python3.12-cryptography> SKIPPED [1] tests/hazmat/primitives/test_aead.py:44: Requires OpenSSL without ChaCha20Poly1305 support
python3.12-cryptography> SKIPPED [1] tests/hazmat/primitives/test_dh.py:380: 256-bit DH keys are not supported in OpenSSL 3.0.0+ (<OpenSSLBackend(version: OpenSSL 3.3.2 3 Sep 2024, FIPS: False, Legacy: True)>)
python3.12-cryptography> SKIPPED [1] tests/hazmat/primitives/test_dh.py:411: DH keys less than 512 bits are unsupported
python3.12-cryptography> SKIPPED [1] tests/hazmat/primitives/test_aes.py:277: AES in dummy-mode mode not supported
python3.12-cryptography> SKIPPED [1] tests/hazmat/primitives/test_ed25519.py:47: Requires OpenSSL without Ed25519 support (<OpenSSLBackend(version: OpenSSL 3.3.2 3 Sep 2024, FIPS: False, Legacy: True)>)
python3.12-cryptography> SKIPPED [1] tests/hazmat/primitives/test_aead.py:516: Requires OpenSSL without AESOCB3 support
python3.12-cryptography> SKIPPED [1] tests/hazmat/primitives/test_ed448.py:27: Requires OpenSSL without Ed448 support (<OpenSSLBackend(version: OpenSSL 3.3.2 3 Sep 2024, FIPS: False, Legacy: True)>)
python3.12-cryptography> SKIPPED [1] tests/hazmat/primitives/test_ed448.py:62: ed448 contexts are not currently supported
python3.12-cryptography> SKIPPED [1] tests/hazmat/primitives/test_rsa.py:305: Test requires a backend without RSA-PSS key support (<OpenSSLBackend(version: OpenSSL 3.3.2 3 Sep 2024, FIPS: False, Legacy: True)>)
python3.12-cryptography> SKIPPED [1] tests/hazmat/primitives/test_rsa.py:2135: Requires FIPS (<OpenSSLBackend(version: OpenSSL 3.3.2 3 Sep 2024, FIPS: False, Legacy: True)>)
python3.12-cryptography> SKIPPED [1] tests/hazmat/primitives/test_rsa.py:2435: Requires FIPS (<OpenSSLBackend(version: OpenSSL 3.3.2 3 Sep 2024, FIPS: False, Legacy: True)>)
python3.12-cryptography> SKIPPED [1] tests/hazmat/primitives/test_scrypt.py:45: Supports scrypt so can't test unsupported path (<OpenSSLBackend(version: OpenSSL 3.3.2 3 Sep 2024, FIPS: False, Legacy: True)>)
python3.12-cryptography> SKIPPED [1] tests/hazmat/primitives/test_pkcs7.py:1154: Requires OpenSSL without PKCS7 support (BoringSSL) (<OpenSSLBackend(version: OpenSSL 3.3.2 3 Sep 2024, FIPS: False, Legacy: True)>)
python3.12-cryptography> SKIPPED [1] tests/hazmat/primitives/test_pkcs7.py:1168: Requires OpenSSL with no PKCS1 v1.5 padding support (<OpenSSLBackend(version: OpenSSL 3.3.2 3 Sep 2024, FIPS: False, Legacy: True)>)
python3.12-cryptography> SKIPPED [1] tests/hazmat/primitives/test_poly1305.py:25: Requires OpenSSL without poly1305 support (<OpenSSLBackend(version: OpenSSL 3.3.2 3 Sep 2024, FIPS: False, Legacy: True)>)
python3.12-cryptography> SKIPPED [1] tests/hazmat/primitives/test_rsa.py:1741: Does not support PKCS1v1.5. (<OpenSSLBackend(version: OpenSSL 3.3.2 3 Sep 2024, FIPS: False, Legacy: True)>)
python3.12-cryptography> SKIPPED [139] ../../../nix/store/ziygfgrrfki93xcr567isy6j2431qp7i-python3.12-pytest-8.3.3/lib/python3.12/site-packages/_pytest/config/__init__.py:1703: no 'wycheproof_root' option found
python3.12-cryptography> SKIPPED [1] tests/hazmat/primitives/test_ec.py:517: ECDSA deterministic signing is supported by this backend <OpenSSLBackend(version: OpenSSL 3.3.2 3 Sep 2024, FIPS: False, Legacy: True)>
python3.12-cryptography> SKIPPED [1] ../../../nix/store/ziygfgrrfki93xcr567isy6j2431qp7i-python3.12-pytest-8.3.3/lib/python3.12/site-packages/_pytest/config/__init__.py:1703: no 'x509_limbo_root' option found
python3.12-cryptography> SKIPPED [1] tests/hazmat/primitives/test_ec.py:776: Requires FIPS (<OpenSSLBackend(version: OpenSSL 3.3.2 3 Sep 2024, FIPS: False, Legacy: True)>)
python3.12-cryptography> SKIPPED [1] tests/hazmat/primitives/test_x25519.py:27: Requires OpenSSL without X25519 support (<OpenSSLBackend(version: OpenSSL 3.3.2 3 Sep 2024, FIPS: False, Legacy: True)>)
python3.12-cryptography> SKIPPED [1] tests/hazmat/primitives/test_x448.py:27: Requires OpenSSL without X448 support (<OpenSSLBackend(version: OpenSSL 3.3.2 3 Sep 2024, FIPS: False, Legacy: True)>)
python3.12-cryptography> SKIPPED [1] tests/hazmat/primitives/test_ssh.py:359: Requires that bcrypt is missing (<OpenSSLBackend(version: OpenSSL 3.3.2 3 Sep 2024, FIPS: False, Legacy: True)>)
python3.12-cryptography> ================= 1 failed, 3101 passed, 163 skipped in 18.08s =================
error: builder for '/nix/store/3kiizilz8zgqhd9cgz55dsc1fl5k8v3y-python3.12-cryptography-43.0.1.drv' failed with exit code 1
```
## Additional context

Rosetta2 emulation seems to be breaking certain mallocs within Rust, I can probably work around this by disabling this test but this may be an indication of future issues especially since there will be even more rosetta-enabled darwins in the future.

Specific specs
- 2023 MBP 16", M3 Pro, 36GB
- Colima v0.8.0, vmType=vz, arch=aarch64, cpus=8, memory=24GB, rosetta=true

## Metadata
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.8.0-51-generic`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.24.11`
 - channels(root): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```
## Notify maintainers

@SuperSandro2000

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/366410
