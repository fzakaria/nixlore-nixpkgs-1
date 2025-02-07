From: "snylonue" <snylonue@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: tuic: build failure due to bad doc tests
Date: Fri, 07 Feb 2025 11:50:40 +0000
Message-ID: <380062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/380062
X-GitHub-Login: snylonue
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

`tuic` could not build any more because the doc test failed during checkPhase.

### Steps to reproduce

run `nix build nixpkgs#tuic`

### Expected behaviour

The build succeeds.

### Screenshots

_No response_

### Relevant log output

```console
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/wh1azinyx8cwmvpimvpj17wgfp92qqkv-source
source root is source
Executing cargoSetupPostUnpackHook
Finished cargoSetupPostUnpackHook
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Executing cargoSetupPostPatchHook
Validating consistency between /build/source/Cargo.lock and /build/cargo-vendor-dir/Cargo.lock
Finished cargoSetupPostPatchHook
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Executing cargoBuildHook
cargoBuildHook flags: -j 32 --target x86_64-unknown-linux-gnu --offline --profile release
warning: virtual workspace defaulting to `resolver = "1"` despite one or more workspace members being on edition 2021 which implies `resolver = "2"`
note: to keep the current resolver, specify `workspace.resolver = "1"` in the workspace root's manifest
note: to use the edition 2021 resolver, specify `workspace.resolver = "2"` in the workspace root's manifest
note: for more details see https://doc.rust-lang.org/cargo/reference/resolver.html#resolver-versions
   Compiling libc v0.2.146
   Compiling proc-macro2 v1.0.60
   Compiling quote v1.0.28
   Compiling unicode-ident v1.0.9
   Compiling cfg-if v1.0.0
   Compiling parking_lot_core v0.9.8
   Compiling smallvec v1.10.0
   Compiling autocfg v1.1.0
   Compiling pin-project-lite v0.2.9
   Compiling cc v1.0.79
   Compiling scopeguard v1.1.0
   Compiling bytes v1.4.0
   Compiling serde v1.0.164
   Compiling spin v0.5.2
   Compiling untrusted v0.7.1
   Compiling thiserror v1.0.40
   Compiling futures-core v0.3.28
   Compiling futures-io v0.3.28
   Compiling ppv-lite86 v0.2.17
   Compiling rustls v0.21.2
   Compiling memchr v2.5.0
   Compiling futures-task v0.3.28
   Compiling tinyvec_macros v0.1.1
   Compiling futures-util v0.3.28
   Compiling rustc-hash v1.1.0
   Compiling pin-utils v0.1.0
   Compiling register-count v0.1.0
   Compiling async-trait v0.1.68
   Compiling crossbeam-utils v0.8.16
   Compiling base64 v0.21.2
   Compiling serde_json v1.0.97
   Compiling byteorder v1.4.3
   Compiling tinyvec v1.6.0
   Compiling humantime v2.1.0
   Compiling futures-sink v0.3.28
   Compiling ryu v1.0.13
   Compiling itoa v1.0.6
   Compiling openssl-probe v0.1.5
   Compiling lexopt v0.3.0
   Compiling rustls-pemfile v1.0.2
   Compiling rustls-native-certs v0.6.3
   Compiling lock_api v0.4.10
   Compiling tokio v1.28.2
   Compiling slab v0.4.8
   Compiling ring v0.16.20
   Compiling num_cpus v1.15.0
   Compiling socket2 v0.4.9
   Compiling mio v0.8.8
   Compiling getrandom v0.2.10
   Compiling socket2 v0.5.3
   Compiling syn v2.0.18
   Compiling rand_core v0.6.4
   Compiling once_cell v1.18.0
   Compiling parking_lot v0.12.1
   Compiling rand_chacha v0.3.1
   Compiling tracing-core v0.1.31
   Compiling rand v0.8.5
   Compiling serde_derive v1.0.164
   Compiling tokio-macros v2.1.0
   Compiling thiserror-impl v1.0.40
   Compiling tracing-attributes v0.1.24
   Compiling rustls-webpki v0.100.1
   Compiling sct v0.7.0
   Compiling tracing v0.1.37
   Compiling quinn-udp v0.4.0
   Compiling quinn-proto v0.10.1
   Compiling tokio-util v0.7.8
   Compiling socks5-proto v0.3.3
   Compiling socks5-server v0.8.3
   Compiling quinn v0.10.1
   Compiling uuid v1.3.4
   Compiling log v0.4.19
   Compiling env_logger v0.10.0
   Compiling tuic v5.0.0 (/build/source/tuic)
   Compiling tuic-quinn v0.1.0 (/build/source/tuic-quinn)
   Compiling tuic-server v1.0.0 (/build/source/tuic-server)
   Compiling tuic-client v1.0.0 (/build/source/tuic-client)
    Finished `release` profile [optimized] target(s) in 37.03s
Executing cargoInstallPostBuildHook
Finished cargoInstallPostBuildHook
Finished cargoBuildHook
buildPhase completed in 37 seconds
Running phase: checkPhase
@nix { "action": "setPhase", "phase": "checkPhase" }
Executing cargoCheckHook
cargoCheckHook flags: -j 32 --profile release --target x86_64-unknown-linux-gnu --offline -- --test-threads=32 --skip=lib
warning: virtual workspace defaulting to `resolver = "1"` despite one or more workspace members being on edition 2021 which implies `resolver = "2"`
note: to keep the current resolver, specify `workspace.resolver = "1"` in the workspace root's manifest
note: to use the edition 2021 resolver, specify `workspace.resolver = "2"` in the workspace root's manifest
   Compiling tuic-client v1.0.0 (/build/source/tuic-client)
    Finished `release` profile [optimized] target(s) in 37.03s
Executing cargoInstallPostBuildHook
Finished cargoInstallPostBuildHook
Finished cargoBuildHook
buildPhase completed in 37 seconds
Running phase: checkPhase
@nix { "action": "setPhase", "phase": "checkPhase" }
Executing cargoCheckHook
cargoCheckHook flags: -j 32 --profile release --target x86_64-unknown-linux-gnu --offline -- --test-threads=32 --skip=lib
warning: virtual workspace defaulting to `resolver = "1"` despite one or more workspace members being on edition 2021 which implies `resolver = "2"`
note: to keep the current resolver, specify `workspace.resolver = "1"` in the workspace root's manifest
note: to use the edition 2021 resolver, specify `workspace.resolver = "2"` in the workspace root's manifest
note: for more details see https://doc.rust-lang.org/cargo/reference/resolver.html#resolver-versions
   Compiling libc v0.2.146
   Compiling cfg-if v1.0.0
   Compiling smallvec v1.10.0
   Compiling pin-project-lite v0.2.9
   Compiling scopeguard v1.1.0
   Compiling bytes v1.4.0
   Compiling untrusted v0.7.1
   Compiling futures-io v0.3.28
   Compiling spin v0.5.2
   Compiling pin-utils v0.1.0
   Compiling ppv-lite86 v0.2.17
   Compiling register-count v0.1.0
   Compiling tinyvec_macros v0.1.1
   Compiling rustc-hash v1.1.0
   Compiling base64 v0.21.2
   Compiling humantime v2.1.0
   Compiling futures-core v0.3.28
   Compiling futures-task v0.3.28
   Compiling memchr v2.5.0
   Compiling ryu v1.0.13
   Compiling byteorder v1.4.3
   Compiling futures-sink v0.3.28
   Compiling itoa v1.0.6
   Compiling lexopt v0.3.0
   Compiling openssl-probe v0.1.5
   Compiling slab v0.4.8
   Compiling serde v1.0.164
   Compiling thiserror v1.0.40
   Compiling crossbeam-utils v0.8.16
   Compiling tinyvec v1.6.0
   Compiling lock_api v0.4.10
   Compiling rustls-pemfile v1.0.2
   Compiling rustls-native-certs v0.6.3
   Compiling futures-util v0.3.28
   Compiling parking_lot_core v0.9.8
   Compiling mio v0.8.8
   Compiling socket2 v0.4.9
   Compiling num_cpus v1.15.0
   Compiling getrandom v0.2.10
   Compiling socket2 v0.5.3
   Compiling rand_core v0.6.4
   Compiling once_cell v1.18.0
   Compiling parking_lot v0.12.1
   Compiling rand_chacha v0.3.1
   Compiling ring v0.16.20
   Compiling tracing-core v0.1.31
   Compiling tokio v1.28.2
   Compiling rand v0.8.5
   Compiling tracing v0.1.37
   Compiling quinn-udp v0.4.0
   Compiling rustls-webpki v0.100.1
   Compiling sct v0.7.0
   Compiling rustls v0.21.2
   Compiling uuid v1.3.4
   Compiling log v0.4.19
   Compiling serde_json v1.0.97
   Compiling env_logger v0.10.0
   Compiling tuic v5.0.0 (/build/source/tuic)
   Compiling quinn-proto v0.10.1
   Compiling socks5-proto v0.3.3
   Compiling tokio-util v0.7.8
   Compiling socks5-server v0.8.3
   Compiling quinn v0.10.1
   Compiling tuic-quinn v0.1.0 (/build/source/tuic-quinn)
   Compiling tuic-client v1.0.0 (/build/source/tuic-client)
   Compiling tuic-server v1.0.0 (/build/source/tuic-server)
    Finished `release` profile [optimized] target(s) in 37.15s
     Running unittests src/lib.rs (target/x86_64-unknown-linux-gnu/release/deps/tuic-005ab0023bce13bb)

running 0 tests

test result: ok. 0 passed; 0 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.00s

     Running unittests src/main.rs (target/x86_64-unknown-linux-gnu/release/deps/tuic_client-e1a48ea534faeb8d)

running 0 tests

test result: ok. 0 passed; 0 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.00s

     Running unittests src/lib.rs (target/x86_64-unknown-linux-gnu/release/deps/tuic_quinn-597157a02db327a7)

running 0 tests

test result: ok. 0 passed; 0 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.00s

     Running unittests src/main.rs (target/x86_64-unknown-linux-gnu/release/deps/tuic_server-7ea73b1dcb5d410f)

running 0 tests

test result: ok. 0 passed; 0 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.00s

   Doc-tests tuic

running 1 test
test tuic/src/../README.md - (line 23) ... FAILED

failures:

---- tuic/src/../README.md - (line 23) stdout ----
error: expected expression, found `^`
 --> tuic/src/../README.md:25:3
  |
4 | ^ ^ ^  ^
  |   ^ expected expression

error: aborting due to 1 previous error

Couldn't compile the test.

failures:
    tuic/src/../README.md - (line 23)

test result: FAILED. 0 passed; 1 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.03s

error: doctest failed, to rerun pass `-p tuic --doc`
```

### Additional context

I think the checkPhase is not needed since there is no test in the source code. 

In fact, the maintainer attempted to bypass the test but it seems not to work any more.
https://github.com/NixOS/nixpkgs/blob/799ba5bffed04ced7067a91798353d360788b30d/pkgs/by-name/tu/tuic/package.nix#L33-L34

After disabling the checkPhase, it builds successfully.
```nix
(self: super: { tuic = super.tuic.overrideAttrs { doCheck = false; }; })
```

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.43.3-senjo-cont, NixOS, 25.05 (Warbler), 25.05.20250204.f7384aa`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - channels(root): `"nixos-23.11, nixos-wsl"`
 - nixpkgs: `/nix/store/chxn74wcnqjg259xbyjhq4ybq8mqp7b4-source`

### Notify maintainers

@oluceps 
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
GitHub: https://github.com/NixOS/nixpkgs/issues/380062
