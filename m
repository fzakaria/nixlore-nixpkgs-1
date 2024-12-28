From: "rldp" <rldp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: bpftrace-0.21.2
Date: Sat, 28 Dec 2024 05:56:50 +0000
Message-ID: <368727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368727
X-GitHub-Login: rldp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Steps To Reproduce

Steps to reproduce the behavior:

nixos-rebuild switch --upgrade

## Build log

Build Log
```
$ nix log /nix/store/nd5xp1ip9lkdzf7h15lhz2gcvn3w2yqh-bpftrace-0.21.2.drv
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/aki01rmg94s46jg7wbayghgpclriw2k1-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
applying patch /nix/store/g9sd7wwaqk6d6c2185r05f212alg2wlj-runqlat-bt-no-includes.patch
patching file tools/runqlat.bt
applying patch /nix/store/h5rn1d2a7ihz47w9h7xfmqxviqndn35g-kheaders-not-found-message-only-on-error.patch
patching file src/CMakeLists.txt
patching file src/main.cpp
patching file src/utils.cpp
Hunk #1 succeeded at 702 (offset -1 lines).
Hunk #2 succeeded at 716 (offset -1 lines).
Hunk #3 succeeded at 757 (offset -1 lines).
patching file src/utils.h
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
fixing cmake files...
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TES>
-- The C compiler identification is GNU 14.2.1
-- The CXX compiler identification is GNU 14.2.1
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - done
-- Check for working C compiler: /nix/store/xcn9p4xxfbvlkpah7pwchpav4ab9d135-gcc-wrapper-14-20241116/bin/gcc - skipped
-- Detecting C compile features
-- Detecting C compile features - done
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Check for working CXX compiler: /nix/store/xcn9p4xxfbvlkpah7pwchpav4ab9d135-gcc-wrapper-14-20241116/bin/g++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done
-- Found ZLIB: /nix/store/cqlaa2xf6lslnizyj9xqa8j0ii1yqw0x-zlib-1.3.1/lib/libz.so (found version "1.3.1")
-- Found LibBcc: /nix/store/gfld0z2d5zmbj1xm2yrflxmq18js43sd-bcc-0.32.0/lib/libbcc.so
-- Looking for bcc_usdt_foreach
-- Looking for bcc_usdt_foreach - found
-- Found LibBpf: /nix/store/7x2jlhj9wjjg4b5azjyphkl853c142ri-libbpf-1.4.7/lib/libbpf.so
-- Performing Test HAVE_LIBBPF_UPROBE_MULTI
-- Performing Test HAVE_LIBBPF_UPROBE_MULTI - Success
-- Found LibElf: /nix/store/wkysiv0sxqs6wn44nb46bbyig4plzsy4-elfutils-0.192/lib/libelf.so
-- Found LibCereal: /nix/store/w6mdhryav7qbapkyw0hmxdqfiq753qlz-cereal-1.3.0/include
-- Found BISON: /nix/store/divlf5r1szymxm91idm9v76nmawjsplz-bison-3.8.2/bin/bison (found version "3.8.2")
-- Found FLEX: /nix/store/gmhlgmbc9fdkyq68w601vnv9l09899hb-flex-2.6.4/bin/flex (found version "2.6.4")
-- Looking for name_to_handle_at
-- Looking for name_to_handle_at - found
-- Found LibBfd: /nix/store/fw1wj32gjs0v8y23p86pma611vx63z2i-binutils-2.43.1-lib/lib/libbfd.so
-- Found LibOpcodes: /nix/store/fw1wj32gjs0v8y23p86pma611vx63z2i-binutils-2.43.1-lib/lib/libopcodes.so
-- Performing Test LIBBFD_DISASM_FOUR_ARGS_SIGNATURE
-- Performing Test LIBBFD_DISASM_FOUR_ARGS_SIGNATURE - Success
-- Performing Test LIBBFD_INIT_DISASM_INFO_FOUR_ARGS_SIGNATURE
-- Performing Test LIBBFD_INIT_DISASM_INFO_FOUR_ARGS_SIGNATURE - Success
-- Please install the libcap development package (missing: LIBPCAP_LIBRARIES LIBPCAP_INCLUDE_DIRS)
-- Looking for sys/sdt.h
-- Looking for sys/sdt.h - not found
-- Could NOT find FFI (missing: FFI_LIBRARIES HAVE_FFI_CALL)
-- Could NOT find LibXml2 (missing: LIBXML2_LIBRARY LIBXML2_INCLUDE_DIR)
CMake Error at CMakeLists.txt:155 (message):
  Unsupported LLVM version found via
  /nix/store/6pxb0i74lizr4s7qkjfq1spqn3y93zsn-llvm-19.1.5-dev/include: 19


CMake Error at CMakeLists.txt:156 (message):
  Only versions between 6 and 18 are supported


CMake Error at CMakeLists.txt:157 (message):
  Specify an LLVM major version using LLVM_REQUESTED_VERSION=<major version>


-- Found LLVM 19.1.5: /nix/store/6pxb0i74lizr4s7qkjfq1spqn3y93zsn-llvm-19.1.5-dev/lib/cmake/llvm
-- Could NOT find FFI (missing: FFI_LIBRARIES HAVE_FFI_CALL)
-- Could NOT find LibXml2 (missing: LIBXML2_LIBRARY LIBXML2_INCLUDE_DIR)
-- Please install the lldb development package (missing: LLDB_LIBRARIES LLDB_INCLUDE_DIRS)
-- Using SYSTEM_INCLUDE_PATHS=/nix/store/kj8hbqx4ds9qm9mq7hyikxyfwwg13kzj-glibc-2.40-36-dev/include
-- Configuring incomplete, errors occurred!
```
## Additional context

## Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.66, NixOS, 25.05 (Warbler), 25.05beta724962.d70bd19e0a38`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - channels(root): `"nixos"`
 - channels(oo): `"nixpkgs"`
 - nixpkgs: `/home/oo/.nix-defexpr/channels/nixpkgs`
 -
## Notify maintainers

@rvl
@thoughtpolice
@martinetd
@mfrw
---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/368727
