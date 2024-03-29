From: "danielbarter" <danielbarter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: sbsigntool aarch64 cross
Date: Fri, 29 Mar 2024 20:05:22 +0000
Message-ID: <300071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/300071
X-GitHub-Login: danielbarter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
`nix-build -E 'with import /path/to/nixpkgs {}; pkgsCross.aarch64-multiplatform.sbsigntool'`

### Build log
```
@nix { "action": "setPhase", "phase": "unpackPhase" }
Running phase: unpackPhase
unpacking source archive /nix/store/y149xplgdgi3n7jivjfz1x8fg9f140r3-sbsigntools
source root is sbsigntools
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: patchPhase
patching script interpreter paths in .
./autogen.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/5lr5n3qa4day8l1ivbwlcby2nknczqkq-bash-5.2p26/bin/bash"
./tests/sign-invalidattach-verify.sh: interpreter directive changed from "#!/bin/bash -e" to "/nix/store/5lr5n3qa4day8l1ivbwlcby2nknczqkq-bash-5.2p26/bin/bash -e"
./tests/sign-attach-verify.sh: interpreter directive changed from "#!/bin/bash -e" to "/nix/store/5lr5n3qa4day8l1ivbwlcby2nknczqkq-bash-5.2p26/bin/bash -e"
./tests/detach-remove.sh: interpreter directive changed from "#!/bin/bash -ex" to "/nix/store/5lr5n3qa4day8l1ivbwlcby2nknczqkq-bash-5.2p26/bin/bash -ex"
./tests/sign-missing-cert.sh: interpreter directive changed from "#!/bin/bash -e" to "/nix/store/5lr5n3qa4day8l1ivbwlcby2nknczqkq-bash-5.2p26/bin/bash -e"
./tests/reattach-warning.sh: interpreter directive changed from "#!/bin/bash -e" to "/nix/store/5lr5n3qa4day8l1ivbwlcby2nknczqkq-bash-5.2p26/bin/bash -e"
./tests/cert-table-header.sh: interpreter directive changed from "#!/bin/bash -e" to "/nix/store/5lr5n3qa4day8l1ivbwlcby2nknczqkq-bash-5.2p26/bin/bash -e"
./tests/sign-missing-key.sh: interpreter directive changed from "#!/bin/bash -e" to "/nix/store/5lr5n3qa4day8l1ivbwlcby2nknczqkq-bash-5.2p26/bin/bash -e"
./tests/sign-verify-detached.sh: interpreter directive changed from "#!/bin/bash -e" to "/nix/store/5lr5n3qa4day8l1ivbwlcby2nknczqkq-bash-5.2p26/bin/bash -e"
./tests/test-wrapper.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/5lr5n3qa4day8l1ivbwlcby2nknczqkq-bash-5.2p26/bin/bash"
./tests/sign-detach-verify.sh: interpreter directive changed from "#!/bin/bash -e" to "/nix/store/5lr5n3qa4day8l1ivbwlcby2nknczqkq-bash-5.2p26/bin/bash -e"
./tests/verify-missing-cert.sh: interpreter directive changed from "#!/bin/bash -e" to "/nix/store/5lr5n3qa4day8l1ivbwlcby2nknczqkq-bash-5.2p26/bin/bash -e"
./tests/sign-missing-image.sh: interpreter directive changed from "#!/bin/bash -e" to "/nix/store/5lr5n3qa4day8l1ivbwlcby2nknczqkq-bash-5.2p26/bin/bash -e"
./tests/resign-warning.sh: interpreter directive changed from "#!/bin/bash -e" to "/nix/store/5lr5n3qa4day8l1ivbwlcby2nknczqkq-bash-5.2p26/bin/bash -e"
./tests/verify-missing-image.sh: interpreter directive changed from "#!/bin/bash -e" to "/nix/store/5lr5n3qa4day8l1ivbwlcby2nknczqkq-bash-5.2p26/bin/bash -e"
./tests/sign-verify.sh: interpreter directive changed from "#!/bin/bash -e" to "/nix/store/5lr5n3qa4day8l1ivbwlcby2nknczqkq-bash-5.2p26/bin/bash -e"
./lib/ccan.git/tools/test_all.sh: interpreter directive changed from "#! /bin/sh" to "/nix/store/5lr5n3qa4day8l1ivbwlcby2nknczqkq-bash-5.2p26/bin/sh"
./lib/ccan.git/tools/create-ccan-tree: interpreter directive changed from "#!/bin/bash" to "/nix/store/5lr5n3qa4day8l1ivbwlcby2nknczqkq-bash-5.2p26/bin/bash"
./lib/ccan.git/ccan/ccan_tokenizer/scripts/message_dump_to_messages.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/5lr5n3qa4day8l1ivbwlcby2nknczqkq-bash-5.2p26/bin/sh"
applying patch /nix/store/sw76i2vhv58r2xdjsywhbxc9n5mwy2la-autoconf.patch
patching file configure.ac
Hunk #1 succeeded at 74 (offset 3 lines).
Hunk #2 succeeded at 94 (offset 3 lines).
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "configurePhase" }
Running phase: configurePhase
substituteStream(): WARNING: '--replace' is deprecated, use --replace-{fail,warn,quiet}. (file 'configure.ac')
lib/ccan.git/tools/create-ccan-tree: line 21: getopt: command not found
Usage: create-ccan-tree [options] <outdir> <depends>...

options:
  -a, --copy-all         copy all files in module tree (not just sources
		         required for build)
  -b, --build-type=TYPE  generate build infrastructure of TYPE
                         (one of 'make', 'make+config', 'automake', 'waf')
```
### Additional context

Can get getopt into scope by adding `utils-linux` as a native build input. The next issue is that some binaries are being generated and run during configuration. Poking at that now.

This is important because since https://github.com/NixOS/nixpkgs/pull/294997, sbsigntool is a dependency for cross building any efi based iso image.

### Notify maintainers

@RaitoBezarius

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/300071
