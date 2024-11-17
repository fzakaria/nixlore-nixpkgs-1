From: "HPRIOR" <HPRIOR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python3.11-dnspython-2.6.1
Date: Sun, 17 Nov 2024 20:41:04 +0000
Message-ID: <356803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/356803
X-GitHub-Login: HPRIOR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Steps To Reproduce
```bash
git clone https://github.com/NixOS/nixpkgs.git
git switch nixos-24.05
nix-build -A python311Packages.dns
```
## Build log

Build Log
```
﻿this derivation will be built:
  /nix/store/ar2ryb4ighb0x0wlzkq0yb5947xa8slz-python3.11-dnspython-2.6.1.drv
building '/nix/store/ar2ryb4ighb0x0wlzkq0yb5947xa8slz-python3.11-dnspython-2.6.1.drv'...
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
unpacking source archive /nix/store/5h226hd26yy7p1l3ypi29x2bmgfabfnx-dnspython-2.6.1.tar.gz
source root is dnspython-2.6.1
setting SOURCE_DATE_EPOCH to timestamp 1580601600 of file dnspython-2.6.1/util/generate-rdatatype-doc.py
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
Executing pypaBuildPhase
Creating a wheel...
* Getting build dependencies for wheel...
* Building wheel...
Successfully built dnspython-2.6.1-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for dnspython-2.6.1-py3-none-any.whl
Finished executing pythonRuntimeDepsCheck
Running phase: installPhase
Executing pypaInstallPhase
Successfully installed dnspython-2.6.1-py3-none-any.whl
Finished executing pypaInstallPhase
Running phase: pythonOutputDistPhase
Executing pythonOutputDistPhase
Finished executing pythonOutputDistPhase
Running phase: fixupPhase
checking for references to /private/tmp/nix-build-python3.11-dnspython-2.6.1.drv-0/ in /nix/store/qh1ql2bp14yg0wyjcf16sgbc0l501has-python3.11-dnspython-2.6.1...
patching script interpreter paths in /nix/store/qh1ql2bp14yg0wyjcf16sgbc0l501has-python3.11-dnspython-2.6.1
stripping (with command strip and flags -S) in  /nix/store/qh1ql2bp14yg0wyjcf16sgbc0l501has-python3.11-dnspython-2.6.1/lib
checking for references to /private/tmp/nix-build-python3.11-dnspython-2.6.1.drv-0/ in /nix/store/yzci558szqxjrl1qy7gppcpfpwn7g7s7-python3.11-dnspython-2.6.1-dist...
patching script interpreter paths in /nix/store/yzci558szqxjrl1qy7gppcpfpwn7g7s7-python3.11-dnspython-2.6.1-dist
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
Running phase: pythonRemoveBinBytecodePhase
Running phase: pythonImportsCheckPhase
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: dns
Running phase: pytestCheckPhase
Executing pytestCheckPhase
============================= test session starts ==============================
platform darwin -- Python 3.11.10, pytest-8.1.1, pluggy-1.4.0
rootdir: /private/tmp/nix-build-python3.11-dnspython-2.6.1.drv-0/dnspython-2.6.1
configfile: pyproject.toml
collected 1345 items / 1 deselected / 1344 selected                            

tests/test_address.py ....                                               [  0%]
tests/test_async.py ..........ss..............s......................    [  3%]
tests/test_bugs.py .......                                               [  4%]
tests/test_constants.py .....                                            [  4%]
tests/test_ddr.py ..                                                     [  4%]
tests/test_dnssec.py ................................................... [  8%]
..............                                                           [  9%]
tests/test_dnssecalgs.py .........                                       [ 10%]
tests/test_doh.py ssssss                                                 [ 10%]
tests/test_doq.py ss                                                     [ 11%]
tests/test_edns.py ...............                                       [ 12%]
tests/test_entropy.py .....                                              [ 12%]
tests/test_exceptions.py .....                                           [ 12%]
tests/test_features.py ....                                              [ 13%]
tests/test_flags.py ............                                         [ 14%]
tests/test_generate.py .................                                 [ 15%]
tests/test_grange.py ..........                                          [ 16%]
tests/test_immutable.py ......                                           [ 16%]
tests/test_message.py .................s................................ [ 20%]
........................                                                 [ 22%]
tests/test_name.py ............s.............s.......................... [ 26%]
..........................ss.........s.......................s.......... [ 31%]
.........................sss......................                       [ 35%]
tests/test_namedict.py ......................                            [ 36%]
tests/test_nsec3.py ..                                                   [ 36%]
tests/test_nsec3_hash.py ...                                             [ 37%]
tests/test_ntoaaton.py ................................................  [ 40%]
tests/test_processing_order.py ..........                                [ 41%]
tests/test_query.py .......................ssssssssssss................  [ 45%]
tests/test_rdata.py .................................................... [ 49%]
...........s..........................                                   [ 51%]
tests/test_rdataset.py ..s...............                                [ 53%]
tests/test_rdtypeandclass.py ..........................                  [ 55%]
tests/test_rdtypeanydnskey.py ..                                         [ 55%]
tests/test_rdtypeanyeui.py ........................                      [ 57%]
tests/test_rdtypeanyloc.py ....                                          [ 57%]
tests/test_rdtypeanytkey.py ....                                         [ 57%]
tests/test_renderer.py .....                                             [ 58%]
tests/test_resolution.py ...............................                 [ 60%]
tests/test_resolver.py ..............................s.................. [ 64%]
..s....................s........................sssssss                  [ 68%]
tests/test_resolver_override.py F.............                           [ 69%]
tests/test_rrset.py .s....................                               [ 70%]
tests/test_rrset_reader.py ............                                  [ 71%]
tests/test_serial.py ...........                                         [ 72%]
tests/test_set.py ...................................................    [ 76%]
tests/test_svcb.py ................                                      [ 77%]
tests/test_tokenizer.py ................................................ [ 81%]
                                                                         [ 81%]
tests/test_transaction.py .............................................. [ 84%]
.                                                                        [ 84%]
tests/test_tsig.py ....................                                  [ 86%]
tests/test_tsigkeyring.py .......                                        [ 86%]
tests/test_ttl.py .......                                                [ 87%]
tests/test_update.py .......................                             [ 88%]
tests/test_wire.py .......                                               [ 89%]
tests/test_xfr.py ...........................ssss                        [ 91%]
tests/test_zone.py ........s............................................ [ 95%]
................................................                         [ 99%]
tests/test_zonedigest.py ...........                                     [100%]

=================================== FAILURES ===================================
____________ OverrideSystemResolverTestCase.test_basic_getaddrinfo _____________

self = <tests.test_resolver_override.OverrideSystemResolverTestCase testMethod=test_basic_getaddrinfo>

    @unittest.skipIf(
        sys.platform == "win32", "avoid windows original getaddrinfo issues"
    )
    def test_basic_getaddrinfo(self):
        self.assertTrue(
            self.equivalent("dns.google", 53, socket.AF_INET, socket.SOCK_DGRAM)
        )
>       self.assertTrue(
            self.equivalent("dns.google", 53, socket.AF_INET6, socket.SOCK_DGRAM)
        )
E       AssertionError: False is not true

tests/test_resolver_override.py:104: AssertionError
----------------------------- Captured stdout call -----------------------------
NOT EQUIVALENT
[(<AddressFamily.AF_INET6: 30>, <SocketKind.SOCK_DGRAM: 2>, 17, '', ('2001:4860:4860::8844', 53, 0, 0)), (<AddressFamily.AF_INET6: 30>, <SocketKind.SOCK_DGRAM: 2>, 17, '', ('2001:4860:4860::8888', 53, 0, 0))]
[(<AddressFamily.AF_INET6: 30>, <SocketKind.SOCK_DGRAM: 2>, 17, '', ('::ffff:8.8.8.8', 53, 0, 0)), (<AddressFamily.AF_INET6: 30>, <SocketKind.SOCK_DGRAM: 2>, 17, '', ('::ffff:8.8.4.4', 53, 0, 0))]
=========================== short test summary info ============================
FAILED tests/test_resolver_override.py::OverrideSystemResolverTestCase::test_basic_getaddrinfo - AssertionError: False is not true
=========== 1 failed, 1292 passed, 51 skipped, 1 deselected in 6.48s ===========
error: builder for '/nix/store/ar2ryb4ighb0x0wlzkq0yb5947xa8slz-python3.11-dnspython-2.6.1.drv' failed with exit code 1;
       last 10 log lines:
       > E       AssertionError: False is not true
       >
       > tests/test_resolver_override.py:104: AssertionError
       > ----------------------------- Captured stdout call -----------------------------
       > NOT EQUIVALENT
       > [(<AddressFamily.AF_INET6: 30>, <SocketKind.SOCK_DGRAM: 2>, 17, '', ('2001:4860:4860::8844', 53, 0, 0)), (<AddressFamily.AF_INET6: 30>, <SocketKind.SOCK_DGRAM: 2>, 17, '', ('2001:4860:4860::8888', 53, 0, 0))]
       > [(<AddressFamily.AF_INET6: 30>, <SocketKind.SOCK_DGRAM: 2>, 17, '', ('::ffff:8.8.8.8', 53, 0, 0)), (<AddressFamily.AF_INET6: 30>, <SocketKind.SOCK_DGRAM: 2>, 17, '', ('::ffff:8.8.4.4', 53, 0, 0))]
       > =========================== short test summary info ============================
       > FAILED tests/test_resolver_override.py::OverrideSystemResolverTestCase::test_basic_getaddrinfo - AssertionError: False is not true
       > =========== 1 failed, 1292 passed, 51 skipped, 1 deselected in 6.48s ===========
       For full logs, run 'nix log /nix/store/ar2ryb4ighb0x0wlzkq0yb5947xa8slz-python3.11-dnspython-2.6.1.drv'.
```
## Additional context

Noticed the error when trying to update my nix darwin system. It's causing various packages to fail:

darwin-rebuild switch --flake /path/to/flake
```
error: builder for '/nix/store/ar2ryb4ighb0x0wlzkq0yb5947xa8slz-python3.11-dnspython-2.6.1.drv' failed with exit code 1;
       last 10 log lines:
       > E       AssertionError: False is not true
       >
       > tests/test_resolver_override.py:104: AssertionError
       > ----------------------------- Captured stdout call -----------------------------
       > NOT EQUIVALENT
       > [(<AddressFamily.AF_INET6: 30>, <SocketKind.SOCK_DGRAM: 2>, 17, '', ('2001:4860:4860::8844', 53, 0, 0)), (<AddressFamily.AF_INET6: 30>, <SocketKind.SOCK_DGRAM: 2>, 17, '', ('2001:4860:4860::8888', 53, 0, 0))]
       > [(<AddressFamily.AF_INET6: 30>, <SocketKind.SOCK_DGRAM: 2>, 17, '', ('::ffff:8.8.4.4', 53, 0, 0)), (<AddressFamily.AF_INET6: 30>, <SocketKind.SOCK_DGRAM: 2>, 17, '', ('::ffff:8.8.8.8', 53, 0, 0))]
       > =========================== short test summary info ============================
       > FAILED tests/test_resolver_override.py::OverrideSystemResolverTestCase::test_basic_getaddrinfo - AssertionError: False is not true
       > ========== 1 failed, 1292 passed, 51 skipped, 1 deselected in 18.69s ===========
       For full logs, run 'nix log /nix/store/ar2ryb4ighb0x0wlzkq0yb5947xa8slz-python3.11-dnspython-2.6.1.drv'.
error: 1 dependencies of derivation '/nix/store/p0mz7pdl4phzw4mh37prapf6dgd2sjxx-python3.11-email-validator-2.1.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/bis1vfh2iv3q25f8kdnxhbagp9ldd2la-python3.11-eventlet-0.35.2.drv' failed to build
error: 1 dependencies of derivation '/nix/store/8k25fiybk5c5qlyv8cjwbcrp750r71dj-python3.11-pymongo-4.6.3.drv' failed to build
error: 1 dependencies of derivation '/nix/store/ilqipg2651gsrnhrsmd59mf9q7g45ilg-python3.11-gunicorn-21.2.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/xv0rg4jfp5cam7cgz4m650imrxl07qkg-python3.11-motor-3.4.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/gxqqqd86pfflf3yx2zfnaflsqcm6dl8r-python3.11-pydantic-2.6.3.drv' failed to build
error: 1 dependencies of derivation '/nix/store/xr0jvhj6i64kycldhw8sy142fbxk121n-python3.11-aiohttp-3.9.5.drv' failed to build
error: 1 dependencies of derivation '/nix/store/0z3cxvpxa8yicvjkd7qdcicm0x748p00-python3.11-cattrs-23.2.3.drv' failed to build
error: 1 dependencies of derivation '/nix/store/vycpdbwjwb29hc165d4jzfkvnidl8yif-python3.11-inflect-7.2.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/202l0i9s7wy6xdr6k3ai99q59msagjji-python3.11-black-24.4.0.drv' failed to build
error (ignored): error: cannot unlink '/private/tmp/nix-build-yaml-language-server-1.14.0.drv-15': Directory not empty
error: 1 dependencies of derivation '/nix/store/866ni3f677bydfqpsl0hspmbga9p17ja-python3.11-elastic-transport-8.13.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/8q4yvkqf272jzf2958vr0jynvaz3js6x-python3.11-lsprotocol-2023.0.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/h03si468mlmc2f569jp972vgh3ijlix1-neovim-0.9.5.drv' failed to build
error (ignored): error: cannot unlink '/private/tmp/nix-build-ghostscript-10.04.0.drv-20/ghostscript-10.04.0': Directory not empty
error: 1 dependencies of derivation '/nix/store/i18qw6xsygdg89aqhavn1wgsh8kfwy1b-python3.11-pytest-benchmark-4.0.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/l8fwjac2i448k4v1q9bfs02bk4nvkqw0-home-manager-applications.drv' failed to build
error: 1 dependencies of derivation '/nix/store/vapdbnqkd3cdvgh4cyym930hbbwvwd4s-home-manager-fonts.drv' failed to build
error: 1 dependencies of derivation '/nix/store/y432n6b5av4rb061j0ghy004qwk73lzi-home-manager-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/fazl09fm2959z127yxj5hd4ml4nx0gls-home-manager-generation.drv' failed to build
error: 1 dependencies of derivation '/nix/store/kr9hgwp2sn2i9s8lgzdl55zwsl70srf6-user-environment.drv' failed to build
error: 1 dependencies of derivation '/nix/store/bfjhpdn62d3g7k6gn92lva90ramsmv7r-activation-harryp.drv' failed to build
error: 1 dependencies of derivation '/nix/store/l1wv8kkhh04gmi4dsqhibmna8an17n4p-darwin-system-24.05.20241116.e8c38b7+darwin4.34588d5.drv' failed to build
```
Here is my config if it helps: https://github.com/HPRIOR/nix-config. Very new to nix so wouldn't be suprised if the error is caused by my setup.

## Metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.1.0, macOS 15.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.18.8`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/dxdcvjnvz3b91gvsrhpb7gp156nnj8bf-source`

## Notify maintainers
@gador

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/356803
