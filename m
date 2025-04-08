From: "kkharji" <kkharji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: qemu-host-cpu-only-for-vm-tests: stdenv-linux/setup: line 269: cd: build: No such file or directory
Date: Tue, 08 Apr 2025 04:59:49 +0000
Message-ID: <396998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/396998
X-GitHub-Login: kkharji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

Trying to build `qemu-host-cpu-only-for-vm-tests` and is failing while trying to build to use microvm (cc @astro 🙏 ).

Seems build directory that doesn’t exist. Maybe incorrect build sequence—creating that out-of-tree directory (or specifying the correct build directory).

### Steps to reproduce

- sudo nixos-rebuild switch with dependency on `qemu-host-cpu-only-for-vm-tests`

### Expected behaviour

Builds without issues

### Screenshots

_No response_

### Relevant log output

### Relevant log output
```console
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/0qr2jpwq9j4z7f1lbanz7igj58amk5j3-qemu-9.2.2.tar.xz
source root is qemu-9.2.2
setting SOURCE_DATE_EPOCH to timestamp 1740407864 of file "qemu-9.2.2/roms/edk2/MdeModulePkg/Library/BrotliCustomDecompressLib/brotli/tests/testdata/zeros.compressed"
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
applying patch /nix/store/v9wwb6ka8smvkibx8hkkfs5804gyafwn-fix-qemu-ga.patch
patching file qga/commands-posix.c
Hunk #1 succeeded at 245 (offset -1 lines).
Hunk #2 succeeded at 256 (offset -1 lines).
Hunk #3 succeeded at 273 (offset -1 lines).
Hunk #4 succeeded at 306 (offset -1 lines).
applying patch /nix/store/sznv233ifzpqm08nxr5vc8sgi976fwqf-3e4546d5bd38a1e98d4bd2de48631abf0398a3a2.diff
patching file target/i386/cpu.c
Hunk #1 succeeded at 7346 (offset 1349 lines).
applying patch /nix/store/04mv0qdi08gq7z1nnr9pi5sx6dk2hjrn-force-uid0-on-9p.patch
patching file hw/9pfs/9p-local.c
Hunk #1 succeeded at 117 with fuzz 2 (offset 33 lines).
Hunk #2 succeeded at 215 (offset 37 lines).
Hunk #3 succeeded at 363 with fuzz 2 (offset 64 lines).
Hunk #4 succeeded at 803 (offset 120 lines).
Hunk #5 succeeded at 953 (offset 134 lines).
Hunk #6 succeeded at 1078 (offset 140 lines).
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
patching script interpreter paths in .
./.gitlab-ci.d/check-patch.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/f2krmq3iv5nibcvn4rw7nrnrciqprdkh-python3-3.12.9/bin/python3"
./.gitlab-ci.d/check-dco.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/f2krmq3iv5nibcvn4rw7nrnrciqprdkh-python3-3.12.9/bin/python3"
./python/tests/pylint.sh: interpreter directive changed from "#!/bin/sh -e" to "/nix/store/58br4vk3q5akf4g8lx0pqzfhn47k3j8d-bash-5.2p37/bin/sh -e"
./python/tests/iotests-mypy.sh: interpreter directive changed from "#!/bin/sh -e" to "/nix/store/58br4vk3q5akf4g8lx0pqzfhn47k3j8d-bash-5.2p37/bin/sh -e"
./python/tests/flake8.sh: interpreter directive changed from "#!/bin/sh -e" to "/nix/store/58br4vk3q5akf4g8lx0pqzfhn47k3j8d-bash-5.2p37/bin/sh -e"
./python/tests/isort.sh: interpreter directive changed from "#!/bin/sh -e" to "/nix/store/58br4vk3q5akf4g8lx0pqzfhn47k3j8d-bash-5.2p37/bin/sh -e"
./python/tests/mypy.sh: interpreter directive changed from "#!/bin/sh -e" to "/nix/store/58br4vk3q5akf4g8lx0pqzfhn47k3j8d-bash-5.2p37/bin/sh -e"
./python/tests/iotests-pylint.sh: interpreter directive changed from "#!/bin/sh -e" to "/nix/store/58br4vk3q5akf4g8lx0pqzfhn47k3j8d-bash-5.2p37/bin/sh -e"
./python/scripts/vendor.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/f2krmq3iv5nibcvn4rw7nrnrciqprdkh-python3-3.12.9/bin/python3"
./python/setup.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/f2krmq3iv5nibcvn4rw7nrnrciqprdkh-python3-3.12.9/bin/python3"
./roms/QemuMacDrivers/cleanup.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/58br4vk3q5akf4g8lx0pqzfhn47k3j8d-bash-5.2p37/bin/sh"
./roms/configure-seabios.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/58br4vk3q5akf4g8lx0pqzfhn47k3j8d-bash-5.2p37/bin/sh"
./roms/ipxe/src/drivers/infiniband/qib_genbits.pl: interpreter directive changed from "#!/usr/bin/perl -w" to "/nix/store/8v0r6qxs5cps7cgcjp215895wja6k0by-perl-5.40.0/bin/perl -w"
./roms/ipxe/src/include/ipxe/efi/import.pl: interpreter directive changed from "#!/usr/bin/perl -w" to "/nix/store/8v0r6qxs5cps7cgcjp215895wja6k0by-perl-5.40.0/bin/perl -w"
./roms/ipxe/src/include/xen/import.pl: interpreter directive changed from "#!/usr/bin/perl -w" to "/nix/store/8v0r6qxs5cps7cgcjp215895wja6k0by-perl-5.40.0/bin/perl -w"
./roms/ipxe/src/util/padimg.pl: interpreter directive changed from "#!/usr/bin/perl -w" to "/nix/store/8v0r6qxs5cps7cgcjp215895wja6k0by-perl-5.40.0/bin/perl -w"
./roms/ipxe/src/util/romcheck.pl: interpreter directive changed from "#!/usr/bin/perl -w" to "/nix/store/8v0r6qxs5cps7cgcjp215895wja6k0by-perl-5.40.0/bin/perl -w"
./roms/ipxe/src/util/genefidsk: interpreter directive changed from "#!/bin/sh" to "/nix/store/58br4vk3q5akf4g8lx0pqzfhn47k3j8d-bash-5.2p37/bin/sh"
./roms/ipxe/src/util/modrom.pl: interpreter directive changed from "#!/usr/bin/perl -w" to "/nix/store/8v0r6qxs5cps7cgcjp215895wja6k0by-perl-5.40.0/bin/perl -w"
./roms/ipxe/src/util/disrom.pl: interpreter directive changed from "#!/usr/bin/perl -w" to "/nix/store/8v0r6qxs5cps7cgcjp215895wja6k0by-perl-5.40.0/bin/perl -w"
./roms/ipxe/src/util/sortobjdump.pl: interpreter directive changed from "#!/usr/bin/perl -w" to "/nix/store/8v0r6qxs5cps7cgcjp215895wja6k0by-perl-5.40.0/bin/perl -w"
./roms/ipxe/src/util/parserom.pl: interpreter directive changed from "#!/usr/bin/env perl" to "/nix/store/8v0r6qxs5cps7cgcjp215895wja6k0by-perl-5.40.0/bin/perl"
./roms/ipxe/src/util/fnrec.pl: interpreter directive changed from "#!/usr/bin/perl -w" to "/nix/store/8v0r6qxs5cps7cgcjp215895wja6k0by-perl-5.40.0/bin/perl -w"
./roms/ipxe/src/util/genkeymap.pl: interpreter directive changed from "#!/usr/bin/perl -w" to "/nix/store/8v0r6qxs5cps7cgcjp215895wja6k0by-perl-5.40.0/bin/perl -w"
./roms/ipxe/src/util/licence.pl: interpreter directive changed from "#!/usr/bin/perl -w" to "/nix/store/8v0r6qxs5cps7cgcjp215895wja6k0by-perl-5.40.0/bin/perl -w"
./roms/ipxe/src/util/fixrom.pl: interpreter directive changed from "#!/usr/bin/perl -w" to "/nix/store/8v0r6qxs5cps7cgcjp215895wja6k0by-perl-5.40.0/bin/perl -w"
./roms/ipxe/src/util/diffsize.pl: interpreter directive changed from "#!/usr/bin/perl -w" to "/nix/store/8v0r6qxs5cps7cgcjp215895wja6k0by-perl-5.40.0/bin/perl -w"
./roms/ipxe/src/util/niclist.pl: interpreter directive changed from "#!/usr/bin/env perl" to "/nix/store/8v0r6qxs5cps7cgcjp215895wja6k0by-perl-5.40.0/bin/perl"
./roms/ipxe/src/util/get-pci-ids: interpreter directive changed from "#! /usr/bin/perl -w" to "/nix/store/8v0r6qxs5cps7cgcjp215895wja6k0by-perl-5.40.0/bin/perl -w"
./roms/ipxe/src/util/symcheck.pl: interpreter directive changed from "#!/usr/bin/perl -w" to "/nix/store/8v0r6qxs5cps7cgcjp215895wja6k0by-perl-5.40.0/bin/perl -w"
./roms/ipxe/src/util/relicense.pl: interpreter directive changed from "#!/usr/bin/perl -w" to "/nix/store/8v0r6qxs5cps7cgcjp215895wja6k0by-perl-5.40.0/bin/perl -w"
./roms/ipxe/src/util/swapdevids.pl: interpreter directive changed from "#!/usr/bin/perl -w" to "/nix/store/8v0r6qxs5cps7cgcjp215895wja6k0by-perl-5.40.0/bin/perl -w"
./roms/ipxe/src/util/catrom.pl: interpreter directive changed from "#!/
./roms/seabios-hppa/scripts/acpi_extract_preprocess.py: interpreter directive changed from "#!/usr/bin/python" to "/nix/store/f2krmq3iv5nibcvn4rw7nrnrciqprdkh-python3-3.12.9/bin/python"
./roms/seabios-hppa/scripts/ldnoexec.py: interpreter directive changed from "#!/usr/bin/env python" to "/nix/store/f2krmq3iv5nibcvn4rw7nrnrciqprdkh-python3-3.12.9/bin/python"
./roms/seabios-hppa/scripts/buildrom.py: interpreter directive changed from "#!/usr/bin/env python" to "/nix/store/f2krmq3iv5nibcvn4rw7nrnrciqprdkh-python3-3.12.9/bin/python"
./roms/seabios-hppa/scripts/tarball.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/58br4vk3q5akf4g8lx0pqzfhn47k3j8d-bash-5.2p37/bin/sh"
./roms/seabios-hppa/scripts/checkrom.py: interpreter directive changed from "#!/usr/bin/env python" to "/nix/store/f2krmq3iv5nibcvn4rw7nrnrciqprdkh-python3-3.12.9/bin/python"
./roms/seabios-hppa/scripts/gen-offsets.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/58br4vk3q5akf4g8lx0pqzfhn47k3j8d-bash-5.2p37/bin/sh"
./roms/seabios-hppa/scripts/buildversion.py: interpreter directive changed from "#!/usr/bin/env python" to "/nix/store/f2krmq3iv5nibcvn4rw7nrnrciqprdkh-python3-3.12.9/bin/python"
./roms/seabios-hppa/scripts/kconfig/check.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/58br4vk3q5akf4g8lx0pqzfhn47k3j8d-bash-5.2p37/bin/sh"
./roms/seabios-hppa/scripts/kconfig/merge_config.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/58br4vk3q5akf4g8lx0pqzfhn47k3j8d-bash-5.2p37/bin/sh"
./roms/skiboot/opal-ci/build-ubuntu-20.04.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/58br4vk3q5akf4g8lx0pqzfhn47k3j8d-bash-5.2p37/bin/bash"
./roms/skiboot/opal-ci/build-centos7.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/58br4vk3q5akf4g8lx0pqzfhn47k3j8d-bash-5.2p37/bin/bash"
./roms/skiboot/opal-ci/build-qemu-powernv.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/58br4vk3q5akf4g8lx0pqzfhn47k3j8d-bash-5.2p37/bin/bash"
./roms/skiboot/opal-ci/build-fedora33.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/58br4vk3q5akf4g8lx0pqzfhn47k3j8d-bash-5.2p37/bin/bash"
./roms/skiboot/opal-ci/build-clang.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/58br4vk3q5akf4g8lx0pqzfhn47k3j8d-bash-5.2p37/bin/bash"
./roms/skiboot/opal-ci/build-ubuntu-18.04.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/58br4vk3q5akf4g8lx0pqzfhn47k3j8d-bash-5.2p37/bin/bash"
./roms/skiboot/opal-ci/build-docs.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/58br4vk3q5akf4g8lx0pqzfhn47k3j8d-bash-5.2p37/bin/bash"
./roms/skiboot/opal-ci/build-ubuntu-latest.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/58br4vk3q5akf4g8lx0pqzfhn47k3j8d-bash-5.2p37/bin/bash"
./roms/skiboot/opal-ci/install-deps-qemu-powernv.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/58br4vk3q5akf4g8lx0pqzfhn47k3j8d-bash-5.2p37/bin/bash"
./roms/skiboot/libstb/sign-with-local-keys.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/58br4vk3q5akf4g8lx0pqzfhn47k3j8d-bash-5.2p37/bin/bash"
./roms/skiboot/libstb/crypto/mbedtls/tests/data_files/print_c.pl: interpreter directive changed from "#!/usr/bin/env perl" to "/nix/store/8v0r6qxs5cps7cgcjp215895wja6k0by-perl-5.40.0/bin/perl"
./roms/skiboot/libstb/crypto/mbedtls/tests/data_files/dir-maxpath/long.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/58br4vk3q5akf4g8lx0pqzfhn47k3j8d-bash-5.2p37/bin/sh"
./roms/skiboot/libstb/crypto/mbedtls/tests/compat.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/58br4vk3q5akf4g8lx0pqzfhn47k3j8d-bash-5.2p37/bin/sh"
./roms/skiboot/libstb/crypto/mbedtls/tests/git-scripts/pre-push.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/58br4vk3q5akf4g8lx0pqzfhn47k3j8d-bash-5.2p37/bin/sh"
./roms/skiboot/libstb/crypto/mbedtls/tests/scripts/depends-hashes.pl: interpreter directive changed from "#!/usr/bin/env perl" to "/nix/store/8v0r6qxs5cps7cgcjp215895wja6k0by-perl-5.40.0/bin/perl"
./roms/skiboot/libstb/crypto/mbedtls/tests/scripts/list-macros.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/58br4vk3q5akf4g8lx0pqzfhn47k3j8d-bash-5.2p37/bin/sh"
./roms/skiboot/libstb/crypto/mbedtls/tests/scripts/list-identifiers.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/58br4vk3q5akf4g8lx0pqzfhn47k3j8d-bash-5.2p37/bin/bash"
./roms/skiboot/libstb/crypto/mbedtls/tests/scripts/doxygen.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/58br4vk3q5akf4g8lx0pqzfhn47k3j8d-bash-5.2p37/bin/sh"
./roms/skiboot/libstb/crypto/mbedtls/tests/scripts/travis-log-failure.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/58br4vk3q5akf4g8lx0pqzfhn47k3j8d-bash-5.2p37/bin/sh"
./roms/skiboot/libstb/crypto/mbedtls/tests/scripts/key-exchanges.pl: interpreter directive changed from "#!/usr/bin/env perl" to "/nix/store/8v0r6qxs5cps7cgcjp215895wja6k0by-perl-5.40.0/bin/perl"
./roms/skiboot/libstb/crypto/mbedtls/tests/scripts/gen_gcm_encrypt.pl: interpreter directive changed from "#!/usr/bin/env perl" to "/nix/store/8v0r6qxs5cps7cgcjp215895wja6k0by-perl-5.40.0/bin/perl"
./roms/skiboot/libstb/crypto/mbedtls/tests/scripts/generate-afl-tests.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/58br4vk3q5akf4g8lx0pqzfhn47k3j8d-bash-5.2p37/bin/sh"
./roms/skiboot/libstb/crypto/mbedtls/tests/scripts/generate_test_code.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/f2krmq3iv5nibcvn4rw7nrnrciqprdkh-python3-3.12.9/bin/python3"
./roms/skiboot/libstb/crypto/mbedtls/tests/scripts/list-symbols.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/58br4vk3q5akf4g8lx0pqzfhn47k3j8d-bash-5.2p37/bin/sh"
./roms/edk2/CryptoPkg/Library/OpensslLib/openssl/util/mktar.sh: interpreter directive changed from "#! /bin/sh" to "/nix/store/58br4vk3q5akf4g8lx0pqzfhn47k3j8d-bash-5.2p37/bin/sh"
./roms/edk2/CryptoPkg/Library/OpensslLib/openssl/util/shlib_wrap.sh.in: interpreter directive changed from "#!/bin/sh" to "/nix/store/58br4vk3q5akf4g8lx0pqzfhn47k3j8d-bash-5.2p37/bin/sh"
./roms/edk2/CryptoPkg/Library/OpensslLib/openssl/util/err-to-raise: 
./tests/qemu-iotests/170: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/58br4vk3q5akf4g8lx0pqzfhn47k3j8d-bash-5.2p37/bin/bash"
./tests/qemu-iotests/226: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/58br4vk3q5akf4g8lx0pqzfhn47k3j8d-bash-5.2p37/bin/bash"
./tests/qemu-iotests/153: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/58br4vk3q5akf4g8lx0pqzfhn47k3j8d-bash-5.2p37/bin/bash"
./tests/qemu-iotests/063: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/58br4vk3q5akf4g8lx0pqzfhn47k3j8d-bash-5.2p37/bin/bash"
./tests/qemu-iotests/212: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/f2krmq3iv5nibcvn4rw7nrnrciqprdkh-python3-3.12.9/bin/python3"
./tests/qemu-iotests/077: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/58br4vk3q5akf4g8lx0pqzfhn47k3j8d-bash-5.2p37/bin/bash"
./tests/qemu-iotests/113: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/58br4vk3q5akf4g8lx0pqzfhn47k3j8d-bash-5.2p37/bin/bash"
./tests/qemu-iotests/149: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/f2krmq3iv5nibcvn4rw7nrnrciqprdkh-python3-3.12.9/bin/python3"
./tests/qemu-iotests/084: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/58br4vk3q5akf4g8lx0pqzfhn47k3j8d-bash-5.2p37/bin/bash"
./tests/qemu-iotests/173: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/58br4vk3q5akf4g8lx0pqzfhn47k3j8d-bash-5.2p37/bin/bash"
./tests/qemu-iotests/165: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/f2krmq3iv5nibcvn4rw7nrnrciqprdkh-python3-3.12.9/bin/python3"
./tests/qemu-iotests/241: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/58br4vk3q5akf4g8lx0pqzfhn47k3j8d-bash-5.2p37/bin/bash"
./tests/qemu-iotests/088: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/58br4vk3q5akf4g8lx0pqzfhn47k3j8d-bash-5.2p37/bin/bash"
./tests/qemu-iotests/042: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/58br4vk3q5akf4g8lx0pqzfhn47k3j8d-bash-5.2p37/bin/bash"
./tests/qemu-iotests/036: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/58br4vk3q5akf4g8lx0pqzfhn47k3j8d-bash-5.2p37/bin/bash"
./tests/qemu-iotests/245: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/f2krmq3iv5nibcvn4rw7nrnrciqprdkh-python3-3.12.9/bin/python3"
./tests/qemu-iotests/171: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/58br4vk3q5akf4g8lx0pqzfhn47k3j8d-bash-5.2p37/bin/bash"
./tests/qemu-iotests/204: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/58br4vk3q5akf4g8lx0pqzfhn47k3j8d-bash-5.2p37/bin/bash"
./tests/qemu-iotests/064: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/58br4vk3q5akf4g8lx0pqzfhn47k3j8d-bash-5.2p37/bin/bash"
./tests/tcg/multiarch/system/validate-memory-counts.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/f2krmq3iv5nibcvn4rw7nrnrciqprdkh-python3-3.12.9/bin/python3"
./tests/tcg/multiarch/check-plugin-output.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/58br4vk3q5akf4g8lx0pqzfhn47k3j8d-bash-5.2p37/bin/bash"
./tests/tcg/i386/test-avx.py: interpreter directive changed from "#! /usr/bin/env python3" to "/nix/store/f2krmq3iv5nibcvn4rw7nrnrciqprdkh-python3-3.12.9/bin/python3"
./tests/tcg/i386/test-mmx.py: interpreter directive changed from "#! /usr/bin/env python3" to "/nix/store/f2krmq3iv5nibcvn4rw7nrnrciqprdkh-python3-3.12.9/bin/python3"
./tests/guest-debug/run-test.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/f2krmq3iv5nibcvn4rw7nrnrciqprdkh-python3-3.12.9/bin/python3"
./tests/uefi-test-tools/build.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/58br4vk3q5akf4g8lx0pqzfhn47k3j8d-bash-5.2p37/bin/bash"
./tests/perf/block/qcow2/convert-blockstatus: interpreter directive changed from "#!/bin/bash" to "/nix/store/58br4vk3q5akf4g8lx0pqzfhn47k3j8d-bash-5.2p37/bin/bash"
./tests/image-fuzzer/runner.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/f2krmq3iv5nibcvn4rw7nrnrciqprdkh-python3-3.12.9/bin/python3"
./tests/dbus-vmstate-daemon.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/58br4vk3q5akf4g8lx0pqzfhn47k3j8d-bash-5.2p37/bin/sh"
./tests/qapi-schema/test-qapi.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/f2krmq3iv5nibcvn4rw7nrnrciqprdkh-python3-3.12.9/bin/python3"
./tests/vm/centos.aarch64: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/f2krmq3iv5nibcvn4rw7nrnrciqprdkh-python3-3.12.9/bin/python3"
./tests/vm/netbsd: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/f2krmq3iv5nibcvn4rw7nrnrciqprdkh-python3-3.12.9/bin/python3"
./tests/vm/openbsd: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/f2krmq3iv5nibcvn4rw7nrnrciqprdkh-python3-3.12.9/bin/python3"
./tests/vm/ubuntu.aarch64: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/f2krmq3iv5nibcvn4rw7nrnrciqprdkh-python3-3.12.9/bin/python3"
./tests/vm/freebsd: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/f2krmq3iv5nibcvn4rw7nrnrciqprdkh-python3-3.12.9/bin/python3"
./tests/vm/haiku.x86_64: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/f2krmq3iv5nibcvn4rw7nrnrciqprdkh-python3-3.12.9/bin/python3"
./tests/multiboot/run_test.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/58br4vk3q5akf4g8lx0pqzfhn47k3j8d-bash-5.2p37/bin/bash"
./tests/migration/initrd-stress.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/58br4vk3q5akf4g8lx0pqzfhn47k3j8d-bash-5.2p37/bin/sh"
./tests/migration/guestperf.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/f2krmq3iv5nibcvn4rw7nrnrciqprdkh-python3-3.12.9/bin/python3"
./tests/migration/guestperf-batch.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/f2krmq3iv5nibcvn4rw7nrnrciqprdkh-python3-3.12.9/bin/python3"
./tests/migration/guestperf-plot.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/f2krmq3iv5nibcvn4rw7nrnrciqprdkh-python3-3.12.9/bin/python3"
./tests/docker/test-build: interpreter directive changed from "#!/bin/bash -e" to "/nix/store/58br4vk3q5akf4g8lx0pqzfhn47k3j8d-bash-5.2p37/bin/bash -e"
./tests/docker/test-unit: interpreter directive changed from "#!/bin/bash -e" to "/nix/store/58br4vk3q5akf4g8lx0pqzfhn47k3j8d-bash-5.2p37/bin/bash -e"
./tests/docker/common.rc: interpreter directive changed from "#!/bin/sh" to "/nix/store/58br4vk3q5akf4g8lx0pqzfhn47k3j8d-bash-5.2p37/bin/sh"
./tests/docker/dockerfiles/debian-bootstrap.pre: interpreter directive changed from "#!/bin/sh" to "/nix/store/58br4vk3q5akf4g8lx0pqzfhn47k3j8d-bash-5.2p37/bin/sh"
./tests/docker/dockerfiles/debian-microblaze-cross.d/build-toolchain.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/58br4vk3q5akf4g8lx0pqzfhn47k3j8d-bash-5.2p37/bin/bash"
./tests/docker/test-fuzz: interpreter directive changed from "#!/bin/bash -e" to "/nix/store/58br4vk3q5akf4g8lx0pqzfhn47k3j8d-bash-5.2p37/bin/bash -e"
./tests/docker/test-block: interpreter directive changed from "#!/bin/bash" to "/nix/store/58br4vk3q5akf4g8lx0pqzfhn47k3j8d-bash-5.2p37/bin/bash"
./tests/docker/run: interpreter directive changed from "#!/bin/bash" to "/nix/store/58br4vk3q5akf4g8lx0pqzfhn47k3j8d-bash-5.2p37/bin/bash"
./tests/docker/test-clang: interpreter directive changed from "#!/bin/bash -e" to "/nix/store/58br4vk3q5akf4g8lx0pqzfhn47k3j8d-bash-5.2p37/bin/bash -e"
./tests/docker/test-full: interpreter directive changed from "#!/bin/bash" to "/nix/store/58br4vk3q5akf4g8lx0pqzfhn47k3j8d-bash-5.2p37/bin/bash"
./tests/docker/test-tsan: interpreter directive changed from "#!/bin/bash -e" to "/nix/store/58br4vk3q5akf4g8lx0pqzfhn47k3j8d-bash-5.2p37/bin/bash -e"
./tests/docker/docker.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/f2krmq3iv5nibcvn4rw7nrnrciqprdkh-python3-3.12.9/bin/python3"
./tests/docker/test-debug: interpreter directive changed from "#!/bin/bash -e" to "/nix/store/58br4vk3q5akf4g8lx0pqzfhn47k3j8d-bash-5.2p37/bin/bash -e"
./tests/docker/test-quick: interpreter directive changed from "#!/bin/bash -e" to "/nix/store/58br4vk3q5akf4g8lx0pqzfhn47k3j8d-bash-5.2p37/bin/bash -e"
./tests/docker/test-static: interpreter directive changed from "#!/bin/bash -e" to "/nix/store/58br4vk3q5akf4g8lx0pqzfhn47k3j8d-bash-5.2p37/bin/bash -e"
./tests/docker/test-mingw: interpreter directive changed from "#!/bin/bash -e" to "/nix/store/58br4vk3q5akf4g8lx0pqzfhn47k3j8d-bash-5.2p37/bin/bash -e"
./tests/docker/test-tcg: interpreter directive changed from "#!/bin/bash -e" to "/nix/store/58br4vk3q5akf4g8lx0pqzfhn47k3j8d-bash-5.2p37/bin/bash -e"
./tests/docker/test-misc: interpreter directive changed from "#!/bin/bash -e" to "/nix/store/58br4vk3q5akf4g8lx0pqzfhn47k3j8d-bash-5.2p37/bin/bash -e"
./tests/lcitool/refresh: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/f2krmq3iv5nibcvn4rw7nrnrciqprdkh-python3-3.12.9/bin/python3"
./tests/lcitool/libvirt-ci/containers/go-fmt/go-fmt.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/58br4vk3q5akf4g8lx0pqzfhn47k3j8d-bash-5.2p37/bin/sh"
./tests/lcitool/libvirt-ci/containers/cirrus-run/cirrus-vars.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/f2krmq3iv5nibcvn4rw7nrnrciqprdkh-python3-3.12.9/bin/python3"
./tests/lcitool/libvirt-ci/containers/check-dco/check-dco.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/f2krmq3iv5nibcvn4rw7nrnrciqprdkh-python3-3.12.9/bin/python3"
./tests/lcitool/libvirt-ci/containers/clang-format/clang-format.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/58br4vk3q5akf4g8lx0pqzfhn47k3j8d-bash-5.2p37/bin/sh"
./tests/lcitool/libvirt-ci/containers/cargo-fmt/cargo-fmt.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/58br4vk3q5akf4g8lx0pqzfhn47k3j8d-bash-5.2p37/bin/sh"
./tests/lcitool/libvirt-ci/containers/black/black.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/58br4vk3q5akf4g8lx0pqzfhn47k3j8d-bash-5.2p37/bin/sh"
./tests/lcitool/libvirt-ci/containers/flake8/flake8.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/58br4vk3q5akf4g8lx0pqzfhn47k3j8d-bash-5.2p37/bin/sh"
./tests/lcitool/libvirt-ci/ci/gitlab/all_mappings_prep_env/opensuse-prep.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/58br4vk3q5akf4g8lx0pqzfhn47k3j8d-bash-5.2p37/bin/sh"
./tests/lcitool/libvirt-ci/ci/gitlab/all_mappings_prep_env/centos-stream-9-prep.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/58br4vk3q5akf4g8lx0pqzfhn47k3j8d-bash-5.2p37/bin/sh"
./tests/lcitool/libvirt-ci/ci/gitlab/all_mappings_prep_env/apt-prep.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/58br4vk3q5akf4g8lx0pqzfhn47k3j8d-bash-5.2p37/bin/sh"
./tests/lcitool/libvirt-ci/ci/gitlab/all_mappings_prep_env/dnf_install_wrapper: interpreter directive changed from "#!/bin/sh" to "/nix/store/58br4vk3q5akf4g8lx0pqzfhn47k3j8d-bash-5.2p37/bin/sh"
./tests/lcitool/libvirt-ci/ci/gitlab/all_mappings_prep_env/alpine-prep.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/58br4vk3q5akf4g8lx0pqzfhn47k3j8d-bash-5.2p37/bin/sh"
./tests/lcitool/libvirt-ci/ci/gitlab/all_mappings_prep_env/fedora-prep.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/58br4vk3q5akf4g8lx0pqzfhn47k3j8d-bash-5.2p37/bin/sh"
./tests/lcitool/libvirt-ci/ci/gitlab/all_mappings_prep_env/centos-stream-8-prep.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/58br4vk3q5akf4g8lx0pqzfhn47k3j8d-bash-5.2p37/bin/sh"
./tests/lcitool/libvirt-ci/bin/lcitool: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/f2krmq3iv5nibcvn4rw7nrnrciqprdkh-python3-3.12.9/bin/python3"
./tests/functional/test_multiprocess.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/f2krmq3iv5nibcvn4rw7nrnrciqprdkh-python3-3.12.9/bin/python3"
./tests/functional/test_empty_cpu_model.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/f2krmq3iv5nibcvn4rw7nrnrciqprdkh-python3-3.12.9/bin/python3"
./tests/functional/test_ppc64_e500.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/f2krmq3iv5nibcvn4rw7nrnrciqprdkh-python3-3.12.9/bin/python3"
./tests/functional/test_arm_raspi2.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/f2krmq3iv5nibcvn4rw7nrnrciqprdkh-python3-3.12.9/bin/python3"
./tests/functional/test_ppc64_tuxrun.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/f2krmq3iv5nibcvn4rw7nrnrciqprdkh-python3-3.12.9/bin/python3"
./tests/functional/test_arm_sx1.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/f2krmq3iv5nibcvn4rw7nrnrciqprdkh-python3-3.12.9/bin/python3"
./tests/functional/test_i386_tuxrun.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/f2krmq3iv5nibcvn4rw7nrnrciqprdkh-python3-3.12.9/bin/python3"
./tests/functional/test_mips64_tuxrun.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/f2krmq3iv5nibcvn4rw7nrnrciqprdkh-python3-3.12.9/bin/python3"
./tests/functional/test_ppc_bamboo.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/f2krmq3iv5nibcvn4rw7nrnrciqprdkh-python3-3.12.9/bin/python3"
./tests/functional/test_virtio_gpu.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/f2krmq3iv5nibcvn4rw7nrnrciqprdkh-python3-3.12.9/bin/python3"
./tests/functional/test_sparc64_tuxrun.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/f2krmq3iv5nibcvn4rw7nrnrciqprdkh-python3-3.12.9/bin/python3"
./tests/functional/test_arm_aspeed.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/f2krmq3iv5nibcvn4rw7nrnrciqprdkh-python3-3.12.9/bin/python3"
./tests/functional/test_arm_orangepi.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/f2krmq3iv5nibcvn4rw7nrnrciqprdkh-python3-3.12.9/bin/python3"
./tests/functional/test_xtensa_lx60.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/f2krmq3iv5nibcvn4rw7nrnrciqprdkh-python3-3.12.9/bin/python3"
./tests/functional/test_arm_vexpress.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/f2krmq3iv5nibcvn4rw7nrnrciqprdkh-python3-3.12.9/bin/python3"
./tests/functional/test_ppc_74xx.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/f2krmq3iv5nibcvn4rw7nrnrciqprdkh-python3-3.12.9/bin/python3"
./tests/functional/test_mipsel_tuxrun.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/f2krmq3iv5nibcvn4rw7nrnrciqprdkh-python3-3.12.9/bin/python3"
./tests/functional/test_virtio_version.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/f2krmq3iv5nibcvn4rw7nrnrciqprdkh-python3-3.12.9/bin/python3"
./tests/functional/test_microblaze_s3adsp1800.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/f2krmq3iv5nibcvn4rw7nrnrciqprdkh-python3-3.12.9/bin/python3"
./tests/functional/test_m68k_q800.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/f2krmq3iv5nibcvn4rw7nrnrciqprdkh-python3-3.12.9/bin/python3"
./tests/functional/test_rx_gdbsim.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/f2krmq3iv5nibcvn4rw7nrnrciqprdkh-python3-3.12.9/bin/python3"
./tests/functional/test_mips_malta.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/f2krmq3iv5nibcvn4rw7nrnrciqprdkh-python3-3.12.9/bin/python3"
./tests/functional/test_mips64el_fuloong2e.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/f2krmq3iv5nibcvn4rw7nrnrciqprdkh-python3-3.12.9/bin/python3"
./tests/functional/test_arm_bpim2u.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/f2krmq3iv5nibcvn4rw7nrnrciqprdkh-python3-3.12.9/bin/python3"
./tests/functional/test_mem_addr_space.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/f2krmq3iv5nibcvn4rw7nrnrciqprdkh-python3-3.12.9/bin/python3"
./tests/functional/test_mips64el_tuxrun.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/f2krmq3iv5nibcvn4rw7nrnrciqprdkh-python3-3.12.9/bin/python3"
./tests/functional/test_riscv32_tuxrun.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/f2krmq3iv5nibcvn4rw7nrnrciqprdkh-python3-3.12.9/bin/python3"
./tests/functional/test_or1k_sim.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/f2krmq3iv5nibcvn4rw7nrnrciqprdkh-python3-3.12.9/bin/python3"
./tests/functional/test_s390x_topology.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/f2krmq3iv5nibcvn4rw7nrnrciqprdkh-python3-3.12.9/bin/python3"
./tests/functional/test_sh4_tuxrun.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/f2krmq3iv5nibcvn4rw7nrnrciqprdkh-python3-3.12.9/bin/python3"
./tests/functional/test_sh4eb_r2d.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/f2krmq3iv5nibcvn4rw7nrnrciqprdkh-python3-3.12.9/bin/python3"
./tests/functional/test_aarch64_sbsaref.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/f2krmq3iv5nibcvn4rw7nrnrciqprdkh-python3-3.12.9/bin/python3"
./tests/functional/test_aarch64_sbsaref_freebsd.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/f2krmq3iv5nibcvn4rw7nrnrciqprdkh-python3-3.12.9/bin/python3"
./tests/functional/test_ppc64_hv.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/f2krmq3iv5nibcvn4rw7nrnrciqprdkh-python3-3.12.9/bin/python3"
./tests/functional/test_arm_bflt.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/f2krmq3iv5nibcvn4rw7nrnrciqprdkh-python3-3.12.9/bin/python3"
./tests/functional/test_sh4_r2d.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/f2krmq3iv5nibcvn4rw7nrnrciqprdkh-python3-3.12.9/bin/python3"
./tests/functional/test_aarch64_tcg_plugins.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/f2krmq3iv5nibcvn4rw7nrnrciqprdkh-python3-3.12.9/bin/python3"
./tests/functional/test_ppc_40p.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/f2krmq3iv5nibcvn4rw7nrnrciqprdkh-python3-3.12.9/bin/python3"
./tests/functional/test_s390x_ccw_virtio.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/f2krmq3iv5nibcvn4rw7nrnrciqprdkh-python3-3.12.9/bin/python3"
./tests/functional/test_ppc_amiga.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/f2krmq3iv5nibcvn4rw7nrnrciqprdkh-python3-3.12.9/bin/python3"
./tests/functional/test_acpi_bits.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/f2krmq3iv5nibcvn4rw7nrnrciqprdkh-python3-3.12.9/bin/python3"
./tests/functional/test_info_usernet.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/f2krmq3iv5nibcvn4rw7nrnrciqprdkh-python3-3.12.9/bin/python3"
./tests/functional/test_riscv64_tuxrun.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/f2krmq3iv5nibcvn4rw7nrnrciqprdkh-python3-3.12.9/bin/python3"
./tests/functional/test_linux_initrd.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/f2krmq3iv5nibcvn4rw7nrnrciqprdkh-python3-3.12.9/bin/python3"
./tests/functional/test_m68k_mcf5208evb.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/f2krmq3iv5nibcvn4rw7nrnrciqprdkh-python3-3.12.9/bin/python3"
./tests/functional/test_ppc_mac.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/f2krmq3iv5nibcvn4rw7nrnrciqprdkh-python3-3.12.9/bin/python3"
./tests/functional/test_m68k_nextcube.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/f2krmq3iv5nibcvn4rw7nrnrciqprdkh-python3-3.12.9/bin/python3"
./tests/functional/test_version.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/f2krmq3iv5nibcvn4rw7nrnrciqprdkh-python3-3.12.9/bin/python3"
./tests/functional/test_ppc64_pseries.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/f2krmq3iv5nibcvn4rw7nrnrciqprdkh-python3-3.12.9/bin/python3"
./tests/functional/test_mips_tuxrun.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/f2krmq3iv5nibcvn4rw7nrnrciqprdkh-python3-3.12.9/bin/python3"
./tests/functional/test_arm_tuxrun.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/f2krmq3iv5nibcvn4rw7nrnrciqprdkh-python3-3.12.9/bin/python3"
./tests/functional/test_netdev_ethtool.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/f2krmq3iv5nibcvn4rw7nrnrciqprdkh-python3-3.12.9/bin/python3"
./tests/functional/test_mipsel_malta.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/f2krmq3iv5nibcvn4rw7nrnrciqprdkh-python3-3.12.9/bin/python3"
./tests/functional/test_arm_collie.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/f2krmq3iv5nibcvn4rw7nrnrciqprdkh-python3-3.12.9/bin/python3"
./tests/functional/test_microblazeel_s3adsp1800.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/f2krmq3iv5nibcvn4rw7nrnrciqprdkh-python3-3.12.9/bin/python3"
./tests/functional/test_aarch64_raspi4.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/f2krmq3iv5nibcvn4rw7nrnrciqprdkh-python3-3.12.9/bin/python3"
./tests/functional/test_aarch64_raspi3.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/f2krmq3iv5nibcvn4rw7nrnrciqprdkh-python3-3.12.9/bin/python3"
./tests/functional/test_cpu_queries.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/f2krmq3iv5nibcvn4rw7nrnrciqprdkh-python3-3.12.9/bin/python3"
./tests/functional/test_ppc_405.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/f2krmq3iv5nibcvn4rw7nrnrciqprdkh-python3-3.12.9/bin/python3"
./tests/functional/test_aarch64_tuxrun.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/f2krmq3iv5nibcvn4rw7nrnrciqprdkh-python3-3.12.9/bin/python3"
./tests/functional/test_mips64el_loongson3v.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/f2krmq3iv5nibcvn4rw7nrnrciqprdkh-python3-3.12.9/bin/python3"
./tests/functional/test_avr_mega2560.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/f2krmq3iv5nibcvn4rw7nrnrciqprdkh-python3-3.12.9/bin/python3"
./tests/functional/test_riscv_opensbi.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/f2krmq3iv5nibcvn4rw7nrnrciqprdkh-python3-3.12.9/bin/python3"
./tests/functional/test_ppc64_powernv.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/f2krmq3iv5nibcvn4rw7nrnrciqprdkh-python3-3.12.9/bin/python3"
./tests/functional/test_x86_cpu_model_versions.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/f2krmq3iv5nibcvn4rw7nrnrciqprdkh-python3-3.12.9/bin/python3"
./tests/functional/test_ppc_mpc8544ds.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/f2krmq3iv5nibcvn4rw7nrnrciqprdkh-python3-3.12.9/bin/python3"
./tests/functional/test_ppc_tuxrun.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/f2krmq3iv5nibcvn4rw7nrnrciqprdkh-python3-3.12.9/bin/python3"
./tests/functional/test_loongarch64_virt.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/f2krmq3iv5nibcvn4rw7nrnrciqprdkh-python3-3.12.9/bin/python3"
./tests/functional/test_arm_integratorcp.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/f2krmq3iv5nibcvn4rw7nrnrciqprdkh-python3-3.12.9/bin/python3"
./tests/functional/test_sparc64_sun4u.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/f2krmq3iv5nibcvn4rw7nrnrciqprdkh-python3-3.12.9/bin/python3"
./tests/functional/test_arm_canona1100.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/f2krmq3iv5nibcvn4rw7nrnrciqprdkh-python3-3.12.9/bin/python3"
./tests/functional/test_x86_64_tuxrun.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/f2krmq3iv5nibcvn4rw7nrnrciqprdkh-python3-3.12.9/bin/python3"
./tests/functional/test_ppc_virtex_ml507.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/f2krmq3iv5nibcvn4rw7nrnrciqprdkh-python3-3.12.9/bin/python3"
./tests/functional/test_sparc_sun4m.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/f2krmq3iv5nibcvn4rw7nrnrciqprdkh-python3-3.12.9/bin/python3"
./tests/functional/test_s390x_tuxrun.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/f2krmq3iv5nibcvn4rw7nrnrciqprdkh-python3-3.12.9/bin/python3"
./tests/functional/test_aarch64_sbsaref_alpine.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/f2krmq3iv5nibcvn4rw7nrnrciqprdkh-python3-3.12.9/bin/python3"
./tests/functional/test_aarch64_virt.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/f2krmq3iv5nibcvn4rw7nrnrciqprdkh-python3-3.12.9/bin/python3"
./tests/functional/test_mips64el_malta.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/f2krmq3iv5nibcvn4rw7nrnrciqprdkh-python3-3.12.9/bin/python3"
./tests/functional/test_alpha_clipper.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/f2krmq3iv5nibcvn4rw7nrnrciqprdkh-python3-3.12.9/bin/python3"
./tests/functional/test_pc_cpu_hotplug_props.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/f2krmq3iv5nibcvn4rw7nrnrciqprdkh-python3-3.12.9/bin/python3"
./linux-user/s390x/syscallhdr.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/58br4vk3q5akf4g8lx0pqzfhn47k3j8d-bash-5.2p37/bin/sh"
./configure: interpreter directive changed from "#!/bin/sh" to "/nix/store/58br4vk3q5akf4g8lx0pqzfhn47k3j8d-bash-5.2p37/bin/sh"
./scripts/clean-header-guards.pl: interpreter directive changed from "#!/usr/bin/env perl" to "/nix/store/8v0r6qxs5cps7cgcjp215895wja6k0by-perl-5.40.0/bin/perl"
./scripts/git-submodule.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/58br4vk3q5akf4g8lx0pqzfhn47k3j8d-bash-5.2p37/bin/sh"
./scripts/codeconverter/converter.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/f2krmq3iv5nibcvn4rw7nrnrciqprdkh-python3-3.12.9/bin/python3"
./scripts/hxtool: interpreter directive changed from "#!/bin/sh" to "/nix/store/58br4vk3q5akf4g8lx0pqzfhn47k3j8d-bash-5.2p37/bin/sh"
./scripts/entitlement.sh: interpreter directive changed from "#!/bin/sh -e" to "/nix/store/58br4vk3q5akf4g8lx0pqzfhn47k3j8d-bash-5.2p37/bin/sh -e"
./scripts/make-release: interpreter directive changed from "#!/bin/bash -e" to "/nix/store/58br4vk3q5akf4g8lx0pqzfhn47k3j8d-bash-5.2p37/bin/bash -e"
./scripts/device-crash-test: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/f2krmq3iv5nibcvn4rw7nrnrciqprdkh-python3-3.12.9/bin/python3"
./scripts/shaderinclude.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/f2krmq3iv5nibcvn4rw7nrnrciqprdkh-python3-3.12.9/bin/python3"
./scripts/archive-source.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/58br4vk3q5akf4g8lx0pqzfhn47k3j8d-bash-5.2p37/bin/bash"
./scripts/kernel-doc: interpreter directive changed from "#!/usr/bin/env perl" to "/nix/store/8v0r6qxs5cps7cgcjp215895wja6k0by-perl-5.40.0/bin/perl"
./scripts/qemu-guest-agent/fsfreeze-hook: interpreter directive changed from "#!/bin/sh" to "/nix/store/58br4vk3q5akf4g8lx0pqzfhn47k3j8d-bash-5.2p37/bin/sh"
./scripts/qemu-guest-agent/fsfreeze-hook.d/mysql-flush.sh.sample: interpreter directive changed from "#!/bin/sh" to "/nix/store/58br4vk3q5akf4g8lx0pqzfhn47k3j8d-bash-5.2p37/bin/sh"
./scripts/qmp/qmp: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/f2krmq3iv5nibcvn4rw7nrnrciqprdkh-python3-3.12.9/bin/python3"
./scripts/qmp/qom-list: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/f2krmq3iv5nibcvn4rw7nrnrciqprdkh-python3-3.12.9/bin/python3"
./scripts/qmp/qom-set: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/f2krmq3iv5nibcvn4rw7nrnrciqprdkh-python3-3.12.9/bin/python3"
./scripts/qmp/qom-tree: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/f2krmq3iv5nibcvn4rw7nrnrciqprdkh-python3-3.12.9/bin/python3"
./scripts/qmp/qom-fuse: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/f2krmq3iv5nibcvn4rw7nrnrciqprdkh-python3-3.12.9/bin/python3"
./scripts/qmp/qom-get: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/f2krmq3iv5nibcvn4rw7nrnrciqprdkh-python3-3.12.9/bin/python3"
./scripts/qmp/qmp-shell: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/f2krmq3iv5nibcvn4rw7nrnrciqprdkh-python3-3.12.9/bin/python3"
./scripts/qmp/qmp-shell-wrap: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/f2krmq3iv5nibcvn4rw7nrnrciqprdkh-python3-3.12.9/bin/python3"
./scripts/qmp/qemu-ga-client: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/f2krmq3iv5nibcvn4rw7nrnrciqprdkh-python3-3.12.9/bin/python3"
./scripts/disas-objdump.pl: interpreter directive changed from "#!/usr/bin/env perl" to "/nix/store/8v0r6qxs5cps7cgcjp215895wja6k0by-perl-5.40.0/bin/perl"
./scripts/oss-fuzz/output_reproducer.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/f2krmq3iv5nibcvn4rw7nrnrciqprdkh-python3-3.12.9/bin/python3"
./scripts/oss-fuzz/reorder_fuzzer_qtest_trace.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/f2krmq3iv5nibcvn4rw7nrnrciqprdkh-python3-3.12.9/bin/python3"
./scripts/oss-fuzz/build.sh: interpreter directive changed from "#!/bin/bash -e" to "/nix/store/58br4vk3q5akf4g8lx0pqzfhn47k3j8d-bash-5.2p37/bin/bash -e"
./scripts/oss-fuzz/minimize_qtest_trace.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/f2krmq3iv5nibcvn4rw7nrnrciqprdkh-python3-3.12.9/bin/python3"
./scripts/simplebench/bench-backup.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/f2krmq3iv5nibcvn4rw7nrnrciqprdkh-python3-3.12.9/bin/python3"
./scripts/simplebench/bench_write_req.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/f2krmq3iv5nibcvn4rw7nrnrciqprdkh-python3-3.12.9/bin/python3"
./scripts/simplebench/bench_prealloc.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/f2krmq3iv5nibcvn4rw7nrnrciqprdkh-python3-3.12.9/bin/python3"
./scripts/simplebench/results_to_text.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/f2krmq3iv5nibcvn4rw7nrnrciqprdkh-python3-3.12.9/bin/python3"
./scripts/simplebench/bench_block_job.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/f2krmq3iv5nibcvn4rw7nrnrciqprdkh-python3-3.12.9/bin/python3"
./scripts/simplebench/img_bench_templater.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/f2krmq3iv5nibcvn4rw7nrnrciqprdkh-python3-3.12.9/bin/python3"
./scripts/cleanup-trace-events.pl: interpreter directive changed from "#!/usr/bin/env perl" to "/nix/store/8v0r6qxs5cps7cgcjp215895wja6k0by-perl-5.40.0/bin/perl"
./scripts/update-mips-syscall-args.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/58br4vk3q5akf4g8lx0pqzfhn47k3j8d-bash-5.2p37/bin/sh"
./scripts/get_maintainer.pl: interpreter directive changed from "#!/usr/bin/env perl" to "/nix/store/8v0r6qxs5cps7cgcjp215895wja6k0by-perl-5.40.0/bin/perl"
./scripts/update-linux-headers.sh: interpreter directive changed from "#!/bin/sh -e" to "/nix/store/58br4vk3q5akf4g8lx0pqzfhn47k3j8d-bash-5.2p37/bin/sh -e"
./scripts/tracetool.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/f2krmq3iv5nibcvn4rw7nrnrciqprdkh-python3-3.12.9/bin/python3"
./scripts/qemu-trace-stap: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/f2krmq3iv5nibcvn4rw7nrnrciqprdkh-python3-3.12.9/bin/python3"
./scripts/kvm/vmxcap: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/f2krmq3iv5nibcvn4rw7nrnrciqprdkh-python3-3.12.9/bin/python3"
./scripts/kvm/kvm_flightrecorder: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/f2krmq3iv5nibcvn4rw7nrnrciqprdkh-python3-3.12.9/bin/python3"
./scripts/replay-dump.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/f2krmq3iv5nibcvn4rw7nrnrciqprdkh-python3-3.12.9/bin/python3"
./scripts/performance/topN_callgrind.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/f2krmq3iv5nibcvn4rw7nrnrciqprdkh-python3-3.12.9/bin/python3"
./scripts/performance/dissect.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/f2krmq3iv5nibcvn4rw7nrnrciqprdkh-python3-3.12.9/bin/python3"
./scripts/performance/topN_perf.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/f2krmq3iv5nibcvn4rw7nrnrciqprdkh-python3-3.12.9/bin/python3"
./scripts/userfaultfd-wrlat.py: interpreter directive changed from "#!/usr/bin/python3" to "/nix/store/f2krmq3iv5nibcvn4rw7nrnrciqprdkh-python3-3.12.9/bin/python3"
./scripts/fix-multiline-comments.sh: interpreter directive changed from "#! /bin/sh" to "/nix/store/58br4vk3q5akf4g8lx0pqzfhn47k3j8d-bash-5.2p37/bin/sh"
./scripts/compare-machine-types.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/f2krmq3iv5nibcvn4rw7nrnrciqprdkh-python3-3.12.9/bin/python3"
./scripts/render_block_graph.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/f2krmq3iv5nibcvn4rw7nrnrciqprdkh-python3-3.12.9/bin/python3"
./scripts/signrom.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/f2krmq3iv5nibcvn4rw7nrnrciqprdkh-python3-3.12.9/bin/python3"
./scripts/vmstate-static-checker.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/f2krmq3iv5nibcvn4rw7nrnrciqprdkh-python3-3.12.9/bin/python3"
./scripts/qemu-binfmt-conf.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/58br4vk3q5akf4g8lx0pqzfhn47k3j8d-bash-5.2p37/bin/sh"
./scripts/python_qmp_updater.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/f2krmq3iv5nibcvn4rw7nrnrciqprdkh-python3-3.12.9/bin/python3"
./scripts/clean-includes: interpreter directive changed from "#!/bin/sh -e" to "/nix/store/58br4vk3q5akf4g8lx0pqzfhn47k3j8d-bash-5.2p37/bin/sh -e"
./scripts/simpletrace.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/f2krmq3iv5nibcvn4rw7nrnrciqprdkh-python3-3.12.9/bin/python3"
./scripts/coverity-scan/run-coverity-scan: interpreter directive changed from "#!/bin/sh -e" to "/nix/store/58br4vk3q5akf4g8lx0pqzfhn47k3j8d-bash-5.2p37/bin/sh -e"
./scripts/checkpatch.pl: interpreter directive changed from "#!/usr/bin/env perl" to "/nix/store/8v0r6qxs5cps7cgcjp215895wja6k0by-perl-5.40.0/bin/perl"
./scripts/make-config-poison.sh: interpreter directive changed from "#! /bin/sh" to "/nix/store/58br4vk3q5akf4g8lx0pqzfhn47k3j8d-bash-5.2p37/bin/sh"
./scripts/analyze-migration.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/f2krmq3iv5nibcvn4rw7nrnrciqprdkh-python3-3.12.9/bin/python3"
./scripts/qemu-plugin-symbols.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/f2krmq3iv5nibcvn4rw7nrnrciqprdkh-python3-3.12.9/bin/python3"
./scripts/analyse-locks-simpletrace.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/f2krmq3iv5nibcvn4rw7nrnrciqprdkh-python3-3.12.9/bin/python3"
./scripts/u2f-setup-gen.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/f2krmq3iv5nibcvn4rw7nrnrciqprdkh-python3-3.12.9/bin/python3"
./scripts/ci/coverage-summary.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/58br4vk3q5akf4g8lx0pqzfhn47k3j8d-bash-5.2p37/bin/sh"
./scripts/ci/gitlab-pipeline-status: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/f2krmq3iv5nibcvn4rw7nrnrciqprdkh-python3-3.12.9/bin/python3"
./scripts/extract-vsssdk-headers: interpreter directive changed from "#! /bin/bash" to "/nix/store/58br4vk3q5akf4g8lx0pqzfhn47k3j8d-bash-5.2p37/bin/bash"
./scripts/analyse-9p-simpletrace.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/f2krmq3iv5nibcvn4rw7nrnrciqprdkh-python3-3.12.9/bin/python3"
./scripts/rust/rust_root_crate.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/58br4vk3q5akf4g8lx0pqzfhn47k3j8d-bash-5.2p37/bin/sh"
./scripts/coverage/compare_gcov_json.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/f2krmq3iv5nibcvn4rw7nrnrciqprdkh-python3-3.12.9/bin/python3"
./scripts/refresh-pxe-roms.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/58br4vk3q5akf4g8lx0pqzfhn47k3j8d-bash-5.2p37/bin/bash"
./scripts/qemu-version.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/58br4vk3q5akf4g8lx0pqzfhn47k3j8d-bash-5.2p37/bin/sh"
./target/xtensa/import_core.sh: interpreter directive changed from "#! /bin/bash -e" to "/nix/store/58br4vk3q5akf4g8lx0pqzfhn47k3j8d-bash-5.2p37/bin/bash -e"
./target/hexagon/hex_common.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/f2krmq3iv5nibcvn4rw7nrnrciqprdkh-python3-3.12.9/bin/python3"
./target/hexagon/idef-parser/prepare: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/58br4vk3q5akf4g8lx0pqzfhn47k3j8d-bash-5.2p37/bin/bash"
./target/hexagon/gen_helper_protos.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/f2krmq3iv5nibcvn4rw7nrnrciqprdkh-python3-3.12.9/bin/python3"
./target/hexagon/gen_tcg_func_table.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/f2krmq3iv5nibcvn4rw7nrnrciqprdkh-python3-3.12.9/bin/python3"
./target/hexagon/gen_helper_funcs.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/f2krmq3iv5nibcvn4rw7nrnrciqprdkh-python3-3.12.9/bin/python3"
./target/hexagon/gen_decodetree.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/f2krmq3iv5nibcvn4rw7nrnrciqprdkh-python3-3.12.9/bin/python3"
./target/hexagon/gen_opcodes_def.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/f2krmq3iv5nibcvn4rw7nrnrciqprdkh-python3-3.12.9/bin/python3"
./target/hexagon/gen_trans_funcs.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/f2krmq3iv5nibcvn4rw7nrnrciqprdkh-python3-3.12.9/bin/python3"
./target/hexagon/gen_op_attribs.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/f2krmq3iv5nibcvn4rw7nrnrciqprdkh-python3-3.12.9/bin/python3"
./target/hexagon/gen_analyze_funcs.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/f2krmq3iv5nibcvn4rw7nrnrciqprdkh-python3-3.12.9/bin/python3"
./target/hexagon/gen_tcg_funcs.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/f2krmq3iv5nibcvn4rw7nrnrciqprdkh-python3-3.12.9/bin/python3"
./target/hexagon/gen_printinsn.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/f2krmq3iv5nibcvn4rw7nrnrciqprdkh-python3-3.12.9/bin/python3"
./subprojects/keycodemapdb/tools/keymap-gen: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/f2krmq3iv5nibcvn4rw7nrnrciqprdkh-python3-3.12.9/bin/python3"
./subprojects/keycodemapdb/tests/python3: interpreter directive changed from "#!/bin/sh" to "/nix/store/58br4vk3q5akf4g8lx0pqzfhn47k3j8d-bash-5.2p37/bin/sh"
./subprojects/keycodemapdb/tests/python2: interpreter directive changed from "#!/bin/sh" to "/nix/store/58br4vk3q5akf4g8lx0pqzfhn47k3j8d-bash-5.2p37/bin/sh"
./subprojects/keycodemapdb/tests/rust: interpreter directive changed from "#!/bin/sh" to "/nix/store/58br4vk3q5akf4g8lx0pqzfhn47k3j8d-bash-5.2p37/bin/sh"
./subprojects/libvfio-user/.github/workflows/pull_request.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/58br4vk3q5akf4g8lx0pqzfhn47k3j8d-bash-5.2p37/bin/sh"
./subprojects/libvfio-user/.github/workflows/coverity.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/58br4vk3q5akf4g8lx0pqzfhn47k3j8d-bash-5.2p37/bin/sh"
./subprojects/libvfio-user/test/test-client-server.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/58br4vk3q5akf4g8lx0pqzfhn47k3j8d-bash-5.2p37/bin/bash"
./subprojects/libvfio-user/test/test-lspci.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/58br4vk3q5akf4g8lx0pqzfhn47k3j8d-bash-5.2p37/bin/bash"
./subprojects/libvfio-user/test/test-linkage.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/58br4vk3q5akf4g8lx0pqzfhn47k3j8d-bash-5.2p37/bin/bash"
substituteStream() in derivation qemu-host-cpu-only-for-vm-tests-9.2.2: WARNING: '--replace' is deprecated, use --replace-{fail,warn,quiet}. (file 'configure')
no configure script, doing nothing
configurePhase completed in 3 minutes 39 seconds
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
/nix/store/9r1nl9ksiyszy4qzzg6y2gcdkca0xmhy-stdenv-linux/setup: line 269: cd: build: No such file or directory
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.63, NixOS, 25.05 (Warbler), 25.05.20241209.a73246e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.10`
 - nixpkgs: `/nix/store/yw6kg4rb9v8s3ypjbpspig5r81m4lr5s-source`

### Notify maintainers

---

**Note for maintainers:** @alyssais

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/396998
