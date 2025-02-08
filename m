From: "mitchmindtree" <mitchmindtree@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: hello-world-rust-wasm32-unknown-none: rustc fails to build hello-world for `pkgsCross.wasm32-unknown-none` with `x86_64-linux` build machine
Date: Sat, 08 Feb 2025 15:31:55 +0000
Message-ID: <380389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/380389
X-GitHub-Login: mitchmindtree
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

When attempting to build a minimal hello-world rust package with `pkgsCross.wasm32-unknown-none`, `rustc` fails to build with a missing `libunwind` error.

### Steps to reproduce

I have a draft PR that demonstrates the issue at #380384.

You can reproduce the error above locally with:

```
NIXPKGS_ALLOW_UNSUPPORTED_SYSTEM=1 nix build --impure github:mitchmindtree/nixpkgs/hello-world-rust-wasm32-unknown-none#hello-world-rust-wasm32-unknown-none
```

### Expected behaviour

rustc should build and then the package should build successfully and place the `.wasm` artifact in `$out`.

### Screenshots

_No response_

### Relevant log output

```console
$ nix log /nix/store/fp6f6bgj0lyldycw9rrqbndcmmd1h8dm-wasm32-unknown-none-rustc-1.84.0.drv
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/9kwsx9lqws4w385hs9h5g77d52z6zmmf-rustc-1.84.0-src.tar.gz
source root is rustc-1.84.0-src
setting SOURCE_DATE_EPOCH to timestamp 1736213169 of file "rustc-1.84.0-src/x.py"
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
patching script interpreter paths in src/etc
src/etc/cpu-usage-over-time-plot.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/bash"
src/etc/rust-gdbgui: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
src/etc/generate-deriving-span-tests.py: interpreter directive changed from "#!/usr/bin/env python" to "/nix/store/0l539chjmcq5kdd43j6dgdjky4sjl7hl-python3-3.12.8/bin/python"
src/etc/cat-and-grep.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
src/etc/generate-keyword-tests.py: interpreter directive changed from "#!/usr/bin/env python" to "/nix/store/0l539chjmcq5kdd43j6dgdjky4sjl7hl-python3-3.12.8/bin/python"
src/etc/indenter: interpreter directive changed from "#!/usr/bin/env python" to "/nix/store/0l539chjmcq5kdd43j6dgdjky4sjl7hl-python3-3.12.8/bin/python"
src/etc/htmldocck.py: interpreter directive changed from "#!/usr/bin/env python" to "/nix/store/0l539chjmcq5kdd43j6dgdjky4sjl7hl-python3-3.12.8/bin/python"
src/etc/dec2flt_table.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/0l539chjmcq5kdd43j6dgdjky4sjl7hl-python3-3.12.8/bin/python3"
src/etc/rust-gdb: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
src/etc/installer/pkg/postinstall: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
src/etc/pre-push.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/bash"
src/etc/rust-lldb: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
patching script interpreter paths in ./configure
./configure: interpreter directive changed from "#!/bin/sh" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/sh"
configure flags: --prefix=/nix/store/8w1ygkpy847vy7qisn8fj50q5dmmzjl6-wasm32-unknown-none-rustc-1.84.0 --sysconfdir=/nix/store/8w1ygkpy847vy7qisn8fj50q5dmmzjl6-wasm32-unknown-none-rustc-1.84.0/etc --rele>
configure: processing command line
configure:
configure: build.configure-args := ['--prefix=/nix/store/8w1ygkpy847vy7qisn8fj50q ...
configure: install.prefix       := /nix/store/8w1ygkpy847vy7qisn8fj50q5dmmzjl6-wa ...
configure: install.sysconfdir   := /nix/store/8w1ygkpy847vy7qisn8fj50q5dmmzjl6-wa ...
configure: rust.channel         := stable
configure: build.rustc          := /nix/store/fyh0f9vqkdgifgi8n1zw5lm0z4iqlw6w-ru ...
configure: build.cargo          := /nix/store/q01clim33r4zdcmmdymmzz6icalpx00s-ca ...
configure: target.x86_64-unknown-linux-gnu.cc := /nix/store/4ijy8jbsiqmj37avrk83g ...
configure: target.x86_64-unknown-linux-gnu.cc := /nix/store/4ijy8jbsiqmj37avrk83g ...
configure: target.wasm32-unknown-unknown.cc := /nix/store/cixicc76abwmvj1vfhdc0x2 ...
configure: target.x86_64-unknown-linux-gnu.linker := /nix/store/4ijy8jbsiqmj37avr ...
configure: target.x86_64-unknown-linux-gnu.linker := /nix/store/4ijy8jbsiqmj37avr ...
configure: target.wasm32-unknown-unknown.linker := /nix/store/cixicc76abwmvj1vfhd ...
configure: target.x86_64-unknown-linux-gnu.cxx := /nix/store/4ijy8jbsiqmj37avrk83 ...
configure: target.x86_64-unknown-linux-gnu.cxx := /nix/store/4ijy8jbsiqmj37avrk83 ...
configure: target.wasm32-unknown-unknown.cxx := /nix/store/cixicc76abwmvj1vfhdc0x ...
configure: target.x86_64-unknown-linux-gnu.crt-static := False
configure: target.x86_64-unknown-linux-gnu.crt-static := False
configure: target.wasm32-unknown-unknown.crt-static := False
configure: target.x86_64-unknown-linux-gnu.llvm-config := /nix/store/15j7mvw36dbg ...
configure: target.x86_64-unknown-linux-gnu.llvm-config := /nix/store/15j7mvw36dbg ...
configure: target.wasm32-unknown-unknown.llvm-config := /nix/store/15j7mvw36dbgyn ...
configure: build.tools          := ['rustc', 'rustdoc', 'rust-analyzer-proc-macro ...
configure: rust.rpath           := True
configure: build.vendor         := True
configure: rust.lld             := False
configure: build.build          := x86_64-unknown-linux-gnu
configure: build.host           := ['x86_64-unknown-linux-gnu']
configure: build.target         := ['wasm32-unknown-unknown']
configure: llvm.link-shared     := True
configure: rust.llvm-bitcode-linker := False
configure: rust.llvm-libunwind  := system
configure: llvm.use-libcxx      := True
configure: profile              := dist
configure:
configure: writing `config.toml` in current directory
configure:
configure: run `python /build/rustc-1.84.0-src/x.py --help`
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Building bootstrap
   Compiling proc-macro2 v1.0.86
   Compiling unicode-ident v1.0.13
   Compiling memchr v2.7.4
   Compiling typenum v1.17.0
   Compiling version_check v0.9.5
   Compiling shlex v1.3.0
   Compiling libc v0.2.159
   Compiling rustix v0.38.37
   Compiling serde v1.0.210
   Compiling crossbeam-utils v0.8.20
   Compiling regex-syntax v0.8.4
   Compiling pkg-config v0.3.31
   Compiling linux-raw-sys v0.4.14
   Compiling bitflags v2.6.0
   Compiling cfg-if v1.0.0
   Compiling clap_lex v0.7.2
   Compiling heck v0.5.0
   Compiling anstyle v1.0.8
   Compiling log v0.4.22
   Compiling same-file v1.0.6
   Compiling serde_json v1.0.128
   Compiling semver v1.0.23
   Compiling itoa v1.0.11
   Compiling cpufeatures v0.2.14
   Compiling ryu v1.0.18
   Compiling bootstrap v0.0.0 (/build/rustc-1.84.0-src/src/bootstrap)
   Compiling home v0.5.9
   Compiling termcolor v1.4.1
   Compiling cc v1.1.22
   Compiling walkdir v2.5.0
   Compiling generic-array v0.14.7
   Compiling clap_builder v4.5.18
error: failed to run custom build command for `serde v1.0.210`

Caused by:
  process didn't exit successfully: `/build/rustc-1.84.0-src/build/bootstrap/debug/build/serde-1ffc481d2c8323bf/build-script-build` (exit status: 127)
  --- stderr
  /build/rustc-1.84.0-src/build/bootstrap/debug/build/serde-1ffc481d2c8323bf/build-script-build: error while loading shared libraries: libunwind.so.1: cannot open shared object file: No such file or dire>
warning: build failed, waiting for other jobs to finish...
error: failed to run custom build command for `serde_json v1.0.128`

Caused by:
  process didn't exit successfully: `/build/rustc-1.84.0-src/build/bootstrap/debug/build/serde_json-53240d76eb7689d8/build-script-build` (exit status: 127)
  --- stderr
  /build/rustc-1.84.0-src/build/bootstrap/debug/build/serde_json-53240d76eb7689d8/build-script-build: error while loading shared libraries: libunwind.so.1: cannot open shared object file: No such file or>
error: failed to run custom build command for `crossbeam-utils v0.8.20`

Caused by:
  process didn't exit successfully: `/build/rustc-1.84.0-src/build/bootstrap/debug/build/crossbeam-utils-fa131148e79d364f/build-script-build` (exit status: 127)
  --- stderr
  /build/rustc-1.84.0-src/build/bootstrap/debug/build/crossbeam-utils-fa131148e79d364f/build-script-build: error while loading shared libraries: libunwind.so.1: cannot open shared object file: No such fi>
failed to run: /nix/store/q01clim33r4zdcmmdymmzz6icalpx00s-cargo-1.84.0/bin/cargo build --manifest-path /build/rustc-1.84.0-src/src/bootstrap/Cargo.toml --frozen
Build completed unsuccessfully in 0:00:02
```

### Additional context

The build works fine on `aarch64-darwin`, so the issue seems to be specifically related to the way that rustc is built when the build machine is `x86_64-linux`.

### System metadata

```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.67, NixOS, 25.05 (Warbler), 25.05.20241227.634fd46`
 - multi-user?: `yes`
 - sandbox: `relaxed`
 - version: `nix-env (Nix) 2.25.3`
 - nixpkgs: `/nix/store/zgzjib5vbxl9l2ridhjfvs1ll6lil8s6-source`
```

Note that while this^ is my system's nixpkgs, I was actually building this package in the nixpkgs repo at commit ad9f53741aebb6eb729a0f3cae79e14aa8adde39 on the branch in the PR linked above.

### Notify maintainers

cc @Mic92 @Havvy @figsoda (random sampling of rustc maintainers)
cc @Ericson2314 (author of some of the cross compilation docs)

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/380389
