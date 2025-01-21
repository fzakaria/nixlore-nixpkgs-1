From: "loewenheim" <loewenheim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pay-respects: Fails to build on macOS
Date: Tue, 21 Jan 2025 10:16:37 +0000
Message-ID: <375485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/375485
X-GitHub-Login: loewenheim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

Building `pay-respects` fails on `nixpkgs` unstable (tried it with the `nixos-unstable` branch as well as current master (547beff605afdf91dfe582fefc5d90ec7c6a5895)). The salient part seems to be ` = note: ld: library not found for -lcurl`.

### Steps to reproduce

Run `nix build .#pay-respects` in a current checkout of `nixpkgs` on macOS.

### Expected behaviour

pay-respects builds successfully

### Screenshots

_No response_

### Relevant log output

```console
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/lyxyyddwhi3m6jz1j5icpm10gz5pgvnw-source
source root is source
Executing cargoSetupPostUnpackHook
unpacking source archive /nix/store/bw9x724zp79wa29w4hpzrrm2svzxkxnl-pay-respects-0.6.10-vendor.tar.gz
Finished cargoSetupPostUnpackHook
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Executing cargoSetupPostPatchHook
Validating consistency between /private/tmp/nix-build-pay-respects-0.6.10.drv-0/source/Cargo.lock and /private/tmp/nix-build-pay-respects-0.6.10.drv-0/pay-respects-0.6.10-vendor.tar.gz/Cargo.lock
Finished cargoSetupPostPatchHook
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Executing cargoBuildHook
cargoBuildHook flags: -j 10 --target aarch64-apple-darwin --offline --profile release
[1m[32m   Compiling[0m proc-macro2 v1.0.92
[1m[32m   Compiling[0m unicode-ident v1.0.14
[1m[32m   Compiling[0m serde v1.0.217
[1m[32m   Compiling[0m libc v0.2.169
[1m[32m   Compiling[0m crossbeam-utils v0.8.21
[1m[32m   Compiling[0m memchr v2.7.4
[1m[32m   Compiling[0m hashbrown v0.15.2
[1m[32m   Compiling[0m equivalent v1.0.1
[1m[32m   Compiling[0m cfg-if v1.0.0
[1m[32m   Compiling[0m serde_json v1.0.135
[1m[32m   Compiling[0m regex-syntax v0.8.5
[1m[32m   Compiling[0m aho-corasick v1.1.3
[1m[32m   Compiling[0m indexmap v2.7.0
[1m[32m   Compiling[0m log v0.4.22
[1m[32m   Compiling[0m bstr v1.11.3
[1m[32m   Compiling[0m shlex v1.3.0
[1m[32m   Compiling[0m serde_yml v0.0.11
[1m[32m   Compiling[0m same-file v1.0.6
[1m[32m   Compiling[0m walkdir v2.5.0
[1m[32m   Compiling[0m cc v1.2.7
[1m[32m   Compiling[0m regex-automata v0.4.9
[1m[32m   Compiling[0m quote v1.0.38
[1m[32m   Compiling[0m crossbeam-epoch v0.9.18
[1m[32m   Compiling[0m syn v2.0.95
[1m[32m   Compiling[0m pkg-config v0.3.31
[1m[32m   Compiling[0m crossbeam-deque v0.8.6
[1m[32m   Compiling[0m bitflags v2.6.0
[1m[32m   Compiling[0m once_cell v1.20.2
[1m[32m   Compiling[0m rustix v0.38.42
[1m[32m   Compiling[0m errno v0.3.10
[1m[32m   Compiling[0m either v1.13.0
[1m[32m   Compiling[0m vcpkg v0.2.15
[1m[32m   Compiling[0m bitflags v1.3.2
[1m[32m   Compiling[0m getrandom v0.2.15
[1m[32m   Compiling[0m globset v0.4.15
[1m[32m   Compiling[0m libz-sys v1.1.20
[1m[32m   Compiling[0m regex v1.11.1
[1m[32m   Compiling[0m ignore v0.4.23
[1m[32m   Compiling[0m ryu v1.0.18
[1m[32m   Compiling[0m itoa v1.0.14
[1m[32m   Compiling[0m globwalk v0.8.1
[1m[32m   Compiling[0m autocfg v1.4.0
[1m[32m   Compiling[0m fastrand v2.3.0
[1m[32m   Compiling[0m winnow v0.5.40
[1m[32m   Compiling[0m smallvec v1.13.2
[1m[32m   Compiling[0m tempfile v3.15.0
[1m[32m   Compiling[0m lock_api v0.4.12
[1m[32m   Compiling[0m libyml v0.0.4
[1m[32m   Compiling[0m arc-swap v1.7.1
[1m[32m   Compiling[0m signal-hook v0.3.17
[1m[32m   Compiling[0m stable_deref_trait v1.2.0
[1m[32m   Compiling[0m serde_derive v1.0.217
[1m[32m   Compiling[0m parking_lot_core v0.9.10
[1m[32m   Compiling[0m itertools v0.11.0
[1m[32m   Compiling[0m curl-sys v0.4.78+curl-8.11.0
[1m[32m   Compiling[0m signal-hook-registry v1.4.2
[1m[32m   Compiling[0m scopeguard v1.2.0
[1m[32m   Compiling[0m normpath v1.3.0
[1m[32m   Compiling[0m base62 v2.0.3
[1m[32m   Compiling[0m winnow v0.6.22
[1m[32m   Compiling[0m siphasher v1.0.1
[1m[32m   Compiling[0m lazy_static v1.5.0
[1m[32m   Compiling[0m rust-i18n v3.1.2
[1m[32m   Compiling[0m mio v0.8.11
[1m[32m   Compiling[0m unicode-width v0.1.14
[1m[32m   Compiling[0m glob v0.3.2
[1m[32m   Compiling[0m signal-hook-mio v0.2.4
[1m[32m   Compiling[0m parking_lot v0.12.3
[1m[32m   Compiling[0m itertools v0.14.0
[1m[32m   Compiling[0m thread_local v1.1.8
[1m[32m   Compiling[0m byteorder v1.5.0
[1m[32m   Compiling[0m curl v0.4.47
[1m[32m   Compiling[0m regex-lite v0.1.6
[1m[32m   Compiling[0m unicode-segmentation v1.12.0
[1m[32m   Compiling[0m fxhash v0.2.1
[1m[32m   Compiling[0m fuzzy-matcher v0.3.7
[1m[32m   Compiling[0m crossterm v0.25.0
[1m[32m   Compiling[0m newline-converter v0.3.0
[1m[32m   Compiling[0m colored v2.2.0
[1m[32m   Compiling[0m socket2 v0.5.8
[1m[32m   Compiling[0m pay-respects-utils v0.1.5 (/private/tmp/nix-build-pay-respects-0.6.10.drv-0/source/utils)
[1m[32m   Compiling[0m smawk v0.3.2
[1m[32m   Compiling[0m dyn-clone v1.0.17
[1m[32m   Compiling[0m sys-locale v0.3.2
[1m[32m   Compiling[0m unicode-linebreak v0.1.5
[1m[32m   Compiling[0m inquire v0.7.5
[1m[32m   Compiling[0m toml_datetime v0.6.8
[1m[32m   Compiling[0m serde_spanned v0.6.8
[1m[32m   Compiling[0m toml_edit v0.19.15
[1m[32m   Compiling[0m triomphe v0.1.14
[1m[32m   Compiling[0m toml_edit v0.22.22
[1m[32m   Compiling[0m textwrap v0.16.1
[1m[32m   Compiling[0m terminal_size v0.4.1
[1m[32m   Compiling[0m toml v0.7.8
[1m[32m   Compiling[0m toml v0.8.19
[1m[32m   Compiling[0m rust-i18n-support v3.1.2
[1m[32m   Compiling[0m pay-respects-parser v0.3.6 (/private/tmp/nix-build-pay-respects-0.6.10.drv-0/source/parser)
[1m[32m   Compiling[0m rust-i18n-macro v3.1.2
[1m[32m   Compiling[0m pay-respects-module-request-ai v0.1.8 (/private/tmp/nix-build-pay-respects-0.6.10.drv-0/source/module-request-ai)
[1m[32m   Compiling[0m pay-respects v0.6.10 (/private/tmp/nix-build-pay-respects-0.6.10.drv-0/source/core)
[1m[32m   Compiling[0m pay-respects-module-runtime-rules v0.1.6 (/private/tmp/nix-build-pay-respects-0.6.10.drv-0/source/module-runtime-rules)
[0m[1m[38;5;9merror[0m[0m[1m: linking with `/nix/store/wkadfwbhn9b4kdih88j7izzy20qw79bk-clang-wrapper-19.1.5/bin/cc` failed: exit status: 1[0m
[0m  [0m[0m[1m[38;5;12m|[0m
[0m  [0m[0m[1m[38;5;12m= [0m[0m[1mnote[0m[0m: env -u IPHONEOS_DEPLOYMENT_TARGET -u TVOS_DEPLOYMENT_TARGET -u XROS_DEPLOYMENT_TARGET LC_ALL="C" PATH="/nix/store/wxy5rpzwclb5cz1jxbdam8mhczqnnavg-rustc-1.83.0/lib/rustlib/aarch64-apple-darwin/bin:/nix/store/ikfdri2li81zaq727y0g1wsl903mj1fi-cargo-1.83.0/bin:/nix/store/1fp8zg1irbz2lbc101fh0gl5w99s5ppd-cargo-auditable-0.6.5/bin:/nix/store/8q86l30fjpgf800jwahdn4kylm99ibg5-pkg-config-wrapper-0.29.2/bin:/nix/store/vrwrgg71b31p519d0zp3d1iabnfs1lci-auditable-cargo-1.83.0/bin:/nix/store/ikfdri2li81zaq727y0g1wsl903mj1fi-cargo-1.83.0/bin:/nix/store/p5amipv0pskx02kwj5ypz3zqk4dbsmsc-rustc-wrapper-1.83.0/bin:/nix/store/wkadfwbhn9b4kdih88j7izzy20qw79bk-clang-wrapper-19.1.5/bin:/nix/store/lm60b0gdds255849nyncy0pdcsfic9dn-clang-19.1.5/bin:/nix/store/p9m0bsw49c5m6wnm3m4fs97yx5rxcmfj-coreutils-9.5/bin:/nix/store/mrqw4zq2wl0y7wrj2fazns5i9c4sc2g1-cctools-binutils-darwin-wrapper-1010.6/bin:/nix/store/c8ar3r33zr4a8n15pz30ivvhmb61gkpv-cctools-binutils-darwin-1010.6/bin:/nix/store/m7cifmd438gi1yjshf3zbsv39h85va66-xcbuild-0.1.1-unstable-2019-11-20-xcrun/bin:/nix/store/p9m0bsw49c5m6wnm3m4fs97yx5rxcmfj-coreutils-9.5/bin:/nix/store/fvxhawhmkpn7ssmgwqjkjkxvchiznvj9-findutils-4.10.0/bin:/nix/store/339w0jdaqpn1gksqkn9cbawvq6058wjm-diffutils-3.10/bin:/nix/store/dzbxz3pglzhwnz01475xqj6p8y0rdm78-gnused-4.9/bin:/nix/store/1bdb707v8jph12q0b3rjqwn1xwjkynp2-gnugrep-3.11/bin:/nix/store/gfcwzclbbrrm4ln0l5rkppwhg36mdh06-gawk-5.3.1/bin:/nix/store/76vvi4a261ni7z03blq8r7cd4j26m7q6-gnutar-1.35/bin:/nix/store/li7r2lv82i1a90k9gir1w7c0rzf8lmir-gzip-1.13/bin:/nix/store/n704avb6mpb9jpjs0wrbsaky7c502ckj-bzip2-1.0.8-bin/bin:/nix/store/kz7hhivh19j3fswz9i5knbq3xwsy7sp5-gnumake-4.4.1/bin:/nix/store/5wjj1f3pa1ndi3kvskm1fcs9kdy2xajf-bash-5.2p37/bin:/nix/store/w0dp4y3r2nknmspzn5mv3c6paj0m77di-patch-2.7.6/bin:/nix/store/9w1scnw1zsdji5xs8ikxq2lczv8fjncn-xz-5.6.3-bin/bin:/nix/store/5x14g258x3bd92sjnn1hkgf4m6048kbl-file-5.46/bin" VSLANG="1033" ZERO_AR_DATE="1" "/nix/store/wkadfwbhn9b4kdih88j7izzy20qw79bk-clang-wrapper-19.1.5/bin/cc" "/private/tmp/nix-build-pay-respects-0.6.10.drv-0/rustcIuHk9b/symbols.o" "/private/tmp/nix-build-pay-respects-0.6.10.drv-0/source/target/aarch64-apple-darwin/release/deps/_pay_respects_fallback_100_request_ai-b874e81a68bc9204._pay_respects_fallback_100_request_ai.a95ffc5dccd82b23-cgu.0.rcgu.o" "/nix/store/wxy5rpzwclb5cz1jxbdam8mhczqnnavg-rustc-1.83.0/lib/rustlib/aarch64-apple-darwin/lib/libcompiler_builtins-28e6491c962c19b0.rlib" "-lcurl" "-liconv" "-framework" "CoreFoundation" "-lSystem" "-lc" "-lm" "-arch" "arm64" "-mmacosx-version-min=11.3.0" "-L" "/private/tmp/nix-build-pay-respects-0.6.10.drv-0/source/target/aarch64-apple-darwin/release/build/libz-sys-8225f9a2bbc10d46/out/lib" "-L" "/private/tmp/nix-build-pay-respects-0.6.10.drv-0/source/target/aarch64-apple-darwin/release/build/libz-sys-8225f9a2bbc10d46/out/lib" "-o" "/private/tmp/nix-build-pay-respects-0.6.10.drv-0/source/target/aarch64-apple-darwin/release/deps/_pay_respects_fallback_100_request_ai-b874e81a68bc9204" "-Wl,-dead_strip" "-nodefaultlibs" "/private/tmp/nix-build-pay-respects-0.6.10.drv-0/source/target/aarch64-apple-darwin/release/deps/_pay_respects_fallback_100_request_ai_audit_data.o" "-Wl,-u,_AUDITABLE_VERSION_INFO"[0m
[0m  [0m[0m[1m[38;5;12m= [0m[0m[1mnote[0m[0m: ld: library not found for -lcurl[0m
[0m          clang: error: linker command failed with exit code 1 (use -v to see invocation)[0m
[0m          [0m

[1m[31merror[0m[1m:[0m could not compile `pay-respects-module-request-ai` (bin "_pay-respects-fallback-100-request-ai") due to 1 previous error
[1m[33mwarning[0m[1m:[0m build failed, waiting for other jobs to finish...
```

### Additional context

I have checked that building `pay-respects` from the same `nixpkgs` commit works on NixOS.

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.0.0, macOS 15.0.1`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.22.1`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `not found`

### Are you using nix-darwin?

No, I am not using nix-darwin.

### Notify maintainers

@SigmaSquadron 
---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+darwin%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/375485
