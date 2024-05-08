From: "phlip9" <phlip9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] sgx-sdk: 2.23 -> 2.24
Date: Wed, 08 May 2024 18:43:59 +0000
Message-ID: <310179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310179
X-GitHub-Login: phlip9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Updates the `sgx-*` package family to the [latest 2.24 release](https://github.com/intel/linux-sgx/releases/tag/sgx_2.24).

**Quick Glossary:**

- **Intel SGX** is a Confidential Computing technology for running enclaves and confidential VMs (Intel TDX) on Intel server CPUs alongside an untrusted hypervisor/Linux/userspace software stack.
- `sgx-sdk` is the top-level SDK for developing Intel SGX enclaves.
- `sgx-psw` (Platform SoftWare) includes the `aesmd` service (Architecture Enclave Service Manager Daemon), which simplifies running enclaves and getting remote attestation quotes.
- `ipp-crypto` is Intel's cryptography library.
- `sgx-azure-dcap-client` is an integration with `aesmd` and Azure cloud so that `aesmd` fetches PCK certs from the local Azure cloud cert cache.
- `sgx-ssl` is a patched version of OpenSSL that runs inside SGX, and is an alternative crypto backend to `ipp-crypto`.

**Commits:**

- sgx-sdk/ipp-crypto: 2021.10.0 -> 2021.11.1

    - gcc 12 and 13 are _still_ failing

    - sgx-sdk now requires FIPS-mode enabled

    - Diff: <https://github.com/intel/ipp-crypto/compare/ippcp_2021.10.0...ippcp_2021.11.1>

    - Changelog: <https://github.com/intel/ipp-crypto/blob/ippcp_2021.11.1/CHANGELOG.md>

- sgx-sdk: 2.23 -> 2.24

    - .patch out a `git submodule update` from `make preparation`.

    - Place the `ipp-crypto/fips_cert.h` header somewhere sgx-sdk can find it.

    - Diff: <https://github.com/intel/linux-sgx/compare/sgx_2.23...sgx_2.24>

    - Changelog: <https://github.com/intel/linux-sgx/releases/tag/sgx_2.24>

- sgx-psw: 2.23 -> 2.24

- sgx-azure-dcap-client: fix warnings

- sgx-ssl: openssl: 3.0.12 -> 3.0.13

These changes were tested on an SGX-enabled Azure gen2 VM (DCSv3) running NixOS.

## Previous update PRs

- [sgx-sdk: 2.21 -> 2.23](https://github.com/NixOS/nixpkgs/pull/283405)

- [sgx-sdk: 2.16 -> 2.21](https://github.com/NixOS/nixpkgs/pull/254845)

## Run simulator tests
```bash
$ nix run .#sgx-sdk.tests.sampleEnclave
$ nix run .#sgx-sdk.tests.localAttestation
$ nix run .#sgx-sdk.tests.remoteAttestation
$ nix run .#sgx-sdk.tests.sealUnseal

$ nix build .#sgx-psw.tests.service
$ nix build .#sgx-azure-dcap-client.tests.suite && ./result/bin/tests
$ nix run .#sgx-ssl.tests.SIM
```
## Run against real SGX hardware

Make sure you're running on a recent x86-64 Intel CPU, against a somewhat recent kernel with the in-tree kernel SGX driver (any NixOS config in the last few years should cover this).

If everything's setup properly, you should see:
```bash
$ journalctl --boot --dmesg --grep=sgx
kernel: sgx: EPC section 0x2c0000000-0x3bfffffff

$ find /dev -name "*sgx*" -ls
 83      0 crw-rw----   1 root     sgx_prv   10, 126 May  8 17:21 /dev/sgx_provision
 84      0 crw-rw----   1 root     sgx       10, 125 May  8 17:21 /dev/sgx_enclave
400      0 drwxr-xr-x   2 root     root           80 May  8 17:21 /dev/sgx
```
In the NixOS `configuration.nix`, add something like:
```nix
  services.aesmd = {
    enable = true;
    # Include this if you're running on Azure
    quoteProviderLibrary = pkgs.sgx-azure-dcap-client;
  };
```
After a quick `nixos-rebuild --switch`, the `aesmd` service should be running:
```bash
$ systemctl status aesmd.service
● aesmd.service - Intel Architectural Enclave Service Manager
     Loaded: loaded (/etc/systemd/system/aesmd.service; enabled; preset: enabled)
     Active: active (running)
    Process: 1469 ExecStartPre=/nix/store/yafphjdidfdanjd0w7p83zarls5248qw-copy-aesmd-data-files.sh (code=exited, status=0/SUCCESS)
   Main PID: 1472 (aesm_service)
         IP: 67.6K in, 13.0K out
         IO: 2.0M read, 64.0K written
      Tasks: 4 (limit: 9516)
     Memory: 4.8M (peak: 5.0M)
        CPU: 125ms
     CGroup: /system.slice/aesmd.service
             └─1472 /nix/store/8jgh6fxa0xkdvv1xbpc9gj7x8pf3fqic-sgx-psw-2.24.100.3/aesm/aesm_service --no-daemon

systemd[1]: Started Intel Architectural Enclave Service Manager.
aesm_service[1472]: The path of system bundle: System Bundle
aesm_service[1472]: ecdsa_quote_service_bundle_name:2.0.0
aesm_service[1472]: epid_quote_service_bundle_name:2.0.0
aesm_service[1472]: le_launch_service_bundle_name:2.0.0
aesm_service[1472]: linux_network_service_bundle_name:2.0.0
aesm_service[1472]: pce_service_bundle_name:2.0.0
aesm_service[1472]: quote_ex_service_bundle_name:2.0.0
aesm_service[1472]: system_bundle:4.0.0
aesm_service[1472]: Azure Quote Provider: libdcap_quoteprov.so [INFO]: Debug Logging Enabled
```
Run the tests:
```bash
$ nix run .#sgx-sdk.runTestsHW
$ nix run .#sgx-azure-dcap-client.tests.suite
$ nix run .#sgx-ssl.tests.HW
```
## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [ ] `sandbox = true`
- [x] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [24.05 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2405.section.md) (or backporting [23.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md) and [23.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/310179
base-commit: c45986857206a69de71af8c46325062d88876cc9
