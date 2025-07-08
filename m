From: "lorinder" <lorinder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: codex
Date: Tue, 08 Jul 2025 01:19:42 +0000
Message-ID: <423354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/423354
X-GitHub-Login: lorinder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

```sh
nix shell 'nixpkgs#codex'
```
results in
``` 
error: builder for '/nix/store/gb5g2442xvxrqsg80lc8qrn6a1v3c5ar-codex-0.2.0.drv' failed with exit code 101;
       last 25 log lines:
       >
       >
       >   cargo:warning=Could not find directory of OpenSSL installation, and this `-sys` crate cannot proceed without this knowledge. If OpenSSL is installed and this crate had trouble finding it,  you can set the `OPENSSL_DIR` environment variable for the compilation process. See stderr section below for further information.
       >
       >   --- stderr
       >
       >
       >   Could not find directory of OpenSSL installation, and this `-sys` crate cannot
       >   proceed without this knowledge. If OpenSSL is installed and this crate had
       >   trouble finding it,  you can set the `OPENSSL_DIR` environment variable for the
       >   compilation process.
       >
       >   Make sure you also have the development packages of openssl installed.
       >   For example, `libssl-dev` on Ubuntu or `openssl-devel` on Fedora.
       >
       >   If you're in a situation where you think the directory *should* be found
       >   automatically, please open a bug at https://github.com/sfackler/rust-openssl
       >   and include information about your system as well as this message.
       >
       >   $HOST = x86_64-unknown-linux-gnu
       >   $TARGET = x86_64-unknown-linux-gnu
       >   openssl-sys = 0.9.107
       >
       >
       > warning: build failed, waiting for other jobs to finish...
       For full logs, run:
         nix log /nix/store/gb5g2442xvxrqsg80lc8qrn6a1v3c5ar-codex-0.2.0.drv
```
This is on nixos, x86-64.

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/302092340

### Relevant log output

```console
Using versionCheckHook
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/fyxcs70z76ipqcawgh6y9wdxddp8hki6-source
source root is source/codex-rs
Executing cargoSetupPostUnpackHook
Finished cargoSetupPostUnpackHook
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Executing cargoSetupPostPatchHook
Validating consistency between /build/source/codex-rs/Cargo.lock and /build/codex-0.2.0-vendor/Cargo.lock
Finished cargoSetupPostPatchHook
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Executing cargoBuildHook
cargoBuildHook flags: -j 24 --target x86_64-unknown-linux-gnu --offline --profile release
[1m[32m   Compiling[0m proc-macro2 v1.0.95
[1m[32m   Compiling[0m unicode-ident v1.0.18
[1m[32m   Compiling[0m cfg-if v1.0.0
[1m[32m   Compiling[0m autocfg v1.4.0
[1m[32m   Compiling[0m libc v0.2.172
[1m[32m   Compiling[0m memchr v2.7.4
[1m[32m   Compiling[0m log v0.4.27
[1m[32m   Compiling[0m smallvec v1.15.0
[1m[32m   Compiling[0m once_cell v1.21.3
[1m[32m   Compiling[0m allocator-api2 v0.2.21
[1m[32m   Compiling[0m parking_lot_core v0.9.10
[1m[32m   Compiling[0m itoa v1.0.15
[1m[32m   Compiling[0m serde v1.0.219
[1m[32m   Compiling[0m equivalent v1.0.2
[1m[32m   Compiling[0m foldhash v0.1.5
[1m[32m   Compiling[0m pin-project-lite v0.2.16
[1m[32m   Compiling[0m shlex v1.3.0
[1m[32m   Compiling[0m bitflags v2.9.0
[1m[32m   Compiling[0m serde_json v1.0.140
[1m[32m   Compiling[0m ryu v1.0.20
[1m[32m   Compiling[0m scopeguard v1.2.0
[1m[32m   Compiling[0m hashbrown v0.15.2
[1m[32m   Compiling[0m regex-syntax v0.8.5
[1m[32m   Compiling[0m crossbeam-utils v0.8.21
[1m[32m   Compiling[0m stable_deref_trait v1.2.0
[1m[32m   Compiling[0m futures-core v0.3.31
[1m[32m   Compiling[0m bytes v1.10.1
[1m[32m   Compiling[0m pkg-config v0.3.32
[1m[32m   Compiling[0m thiserror v1.0.69
[1m[32m   Compiling[0m anyhow v1.0.98
[1m[32m   Compiling[0m cc v1.2.19
[1m[32m   Compiling[0m tracing-core v0.1.33
[1m[32m   Compiling[0m heck v0.5.0
[1m[32m   Compiling[0m writeable v0.5.5
[1m[32m   Compiling[0m icu_locid_transform_data v1.5.1
[1m[32m   Compiling[0m litemap v0.7.5
[1m[32m   Compiling[0m icu_properties_data v1.5.1
[1m[32m   Compiling[0m rustversion v1.0.20
[1m[32m   Compiling[0m futures-sink v0.3.31
[1m[32m   Compiling[0m icu_normalizer_data v1.5.1
[1m[32m   Compiling[0m minimal-lexical v0.2.1
[1m[32m   Compiling[0m lock_api v0.4.12
[1m[32m   Compiling[0m num-traits v0.2.19
[1m[32m   Compiling[0m slab v0.4.9
[1m[32m   Compiling[0m either v1.15.0
[1m[32m   Compiling[0m rustix v1.0.5
[1m[32m   Compiling[0m futures-channel v0.3.31
[1m[32m   Compiling[0m utf16_iter v1.0.5
[1m[32m   Compiling[0m linux-raw-sys v0.9.4
[1m[32m   Compiling[0m aho-corasick v1.1.3
[1m[32m   Compiling[0m nom v7.1.3
[1m[32m   Compiling[0m fnv v1.0.7
[1m[32m   Compiling[0m write16 v1.0.0
[1m[32m   Compiling[0m pin-utils v0.1.0
[1m[32m   Compiling[0m indexmap v2.9.0
[1m[32m   Compiling[0m utf8_iter v1.0.4
[1m[32m   Compiling[0m futures-task v0.3.31
[1m[32m   Compiling[0m futures-io v0.3.31
[1m[32m   Compiling[0m vcpkg v0.2.15
[1m[32m   Compiling[0m quote v1.0.40
[1m[32m   Compiling[0m utf8parse v0.2.2
[1m[32m   Compiling[0m percent-encoding v2.3.1
[1m[32m   Compiling[0m unicode-width v0.1.14
[1m[32m   Compiling[0m getrandom v0.3.2
[1m[32m   Compiling[0m regex-syntax v0.6.29
[1m[32m   Compiling[0m form_urlencoded v1.2.1
[1m[32m   Compiling[0m http v1.3.1
[1m[32m   Compiling[0m syn v2.0.100
[1m[32m   Compiling[0m overload v0.1.1
[1m[32m   Compiling[0m lazy_static v1.5.0
[1m[32m   Compiling[0m zerocopy v0.8.24
[1m[32m   Compiling[0m anstyle-parse v0.2.6
[1m[32m   Compiling[0m nu-ansi-term v0.46.0
[1m[32m   Compiling[0m tracing-log v0.2.0
[1m[32m   Compiling[0m sharded-slab v0.1.7
[1m[32m   Compiling[0m thread_local v1.1.8
[1m[32m   Compiling[0m paste v1.0.15
[1m[32m   Compiling[0m anstyle-query v1.1.2
[1m[32m   Compiling[0m ident_case v1.0.1
[1m[32m   Compiling[0m colorchoice v1.0.3
[1m[32m   Compiling[0m is_terminal_polyfill v1.70.1
[1m[32m   Compiling[0m strsim v0.11.1
[1m[32m   Compiling[0m unicode-segmentation v1.12.0
[1m[32m   Compiling[0m anstyle v1.0.10
[1m[32m   Compiling[0m httparse v1.10.1
[1m[32m   Compiling[0m openssl v0.10.72
[1m[32m   Compiling[0m foreign-types-shared v0.1.1
[1m[32m   Compiling[0m time-core v0.1.4
[1m[32m   Compiling[0m foreign-types v0.3.2
[1m[32m   Compiling[0m atomic-waker v1.1.2
[1m[32m   Compiling[0m anstream v0.6.18
[1m[32m   Compiling[0m native-tls v0.2.14
[1m[32m   Compiling[0m try-lock v0.2.5
[1m[32m   Compiling[0m num-conv v0.1.0
[1m[32m   Compiling[0m powerfmt v0.2.0
[1m[32m   Compiling[0m num-integer v0.1.46
[1m[32m   Compiling[0m want v0.3.1
[1m[32m   Compiling[0m tower-service v0.3.3
[1m[32m   Compiling[0m time-macros v0.2.22
[1m[32m   Compiling[0m deranged v0.4.0
[1m[32m   Compiling[0m num_threads v0.1.7
[1m[32m   Compiling[0m openssl-sys v0.9.107
[1m[32m   Compiling[0m openssl-probe v0.1.6
[1m[32m   Compiling[0m clap_lex v0.7.4
[1m[32m   Compiling[0m base64 v0.22.1
[1m[32m   Compiling[0m num-bigint v0.4.6
[1m[32m   Compiling[0m http-body v1.0.1
[1m[32m   Compiling[0m crossbeam-epoch v0.9.18
[1m[32m   Compiling[0m tree-sitter-bash v0.23.3
[1m[32m   Compiling[0m concurrent-queue v2.5.0
[1m[32m   Compiling[0m http-body-util v0.1.3
[1m[32m   Compiling[0m itertools v0.13.0
[1m[32m   Compiling[0m path-dedot v3.1.1
[1m[32m   Compiling[0m sync_wrapper v1.0.2
[1m[32m   Compiling[0m signal-hook-registry v1.4.5
[1m[32m   Compiling[0m mio v1.0.3
[1m[32m   Compiling[0m socket2 v0.5.9
[1m[33mwarning[0m[1m:[0m openssl-sys@0.9.107: Could not find directory of OpenSSL installation, and this `-sys` crate cannot proceed without this knowledge. If OpenSSL is installed and this crate had trouble finding it,  you can set the `OPENSSL_DIR` environment variable for the compilation process. See stderr section below for further information.
[1m[31merror[0m[1m:[0m failed to run custom build command for `openssl-sys v0.9.107`

Caused by:
  process didn't exit successfully: `/build/source/codex-rs/target/release/build/openssl-sys-20de8348ae85c320/build-script-main` (exit status: 101)
  --- stdout
  cargo:rustc-check-cfg=cfg(osslconf, values("OPENSSL_NO_OCB", "OPENSSL_NO_SM4", "OPENSSL_NO_SEED", "OPENSSL_NO_CHACHA", "OPENSSL_NO_CAST", "OPENSSL_NO_IDEA", "OPENSSL_NO_CAMELLIA", "OPENSSL_NO_RC4", "OPENSSL_NO_BF", "OPENSSL_NO_PSK", "OPENSSL_NO_DEPRECATED_3_0", "OPENSSL_NO_SCRYPT", "OPENSSL_NO_SM3", "OPENSSL_NO_RMD160", "OPENSSL_NO_EC2M", "OPENSSL_NO_OCSP", "OPENSSL_NO_CMS", "OPENSSL_NO_COMP", "OPENSSL_NO_SOCK", "OPENSSL_NO_STDIO", "OPENSSL_NO_EC", "OPENSSL_NO_SSL3_METHOD", "OPENSSL_NO_KRB5", "OPENSSL_NO_TLSEXT", "OPENSSL_NO_SRP", "OPENSSL_NO_RFC3779", "OPENSSL_NO_SHA", "OPENSSL_NO_NEXTPROTONEG", "OPENSSL_NO_ENGINE", "OPENSSL_NO_BUF_FREELISTS", "OPENSSL_NO_RC2"))
  cargo:rustc-check-cfg=cfg(openssl)
  cargo:rustc-check-cfg=cfg(libressl)
  cargo:rustc-check-cfg=cfg(boringssl)
  cargo:rustc-check-cfg=cfg(awslc)
  cargo:rustc-check-cfg=cfg(libressl250)
  cargo:rustc-check-cfg=cfg(libressl251)
  cargo:rustc-check-cfg=cfg(libressl252)
  cargo:rustc-check-cfg=cfg(libressl261)
  cargo:rustc-check-cfg=cfg(libressl270)
  cargo:rustc-check-cfg=cfg(libressl271)
  cargo:rustc-check-cfg=cfg(libressl273)
  cargo:rustc-check-cfg=cfg(libressl280)
  cargo:rustc-check-cfg=cfg(libressl281)
  cargo:rustc-check-cfg=cfg(libressl291)
  cargo:rustc-check-cfg=cfg(libressl310)
  cargo:rustc-check-cfg=cfg(libressl321)
  cargo:rustc-check-cfg=cfg(libressl332)
  cargo:rustc-check-cfg=cfg(libressl340)
  cargo:rustc-check-cfg=cfg(libressl350)
  cargo:rustc-check-cfg=cfg(libressl360)
  cargo:rustc-check-cfg=cfg(libressl361)
  cargo:rustc-check-cfg=cfg(libressl370)
  cargo:rustc-check-cfg=cfg(libressl380)
  cargo:rustc-check-cfg=cfg(libressl381)
  cargo:rustc-check-cfg=cfg(libressl382)
  cargo:rustc-check-cfg=cfg(libressl390)
  cargo:rustc-check-cfg=cfg(libressl400)
  cargo:rustc-check-cfg=cfg(libressl410)
  cargo:rustc-check-cfg=cfg(ossl101)
  cargo:rustc-check-cfg=cfg(ossl102)
  cargo:rustc-check-cfg=cfg(ossl102f)
  cargo:rustc-check-cfg=cfg(ossl102h)
  cargo:rustc-check-cfg=cfg(ossl110)
  cargo:rustc-check-cfg=cfg(ossl110f)
  cargo:rustc-check-cfg=cfg(ossl110g)
  cargo:rustc-check-cfg=cfg(ossl110h)
  cargo:rustc-check-cfg=cfg(ossl111)
  cargo:rustc-check-cfg=cfg(ossl111b)
  cargo:rustc-check-cfg=cfg(ossl111c)
  cargo:rustc-check-cfg=cfg(ossl111d)
  cargo:rustc-check-cfg=cfg(ossl300)
  cargo:rustc-check-cfg=cfg(ossl310)
  cargo:rustc-check-cfg=cfg(ossl320)
  cargo:rustc-check-cfg=cfg(ossl330)
  cargo:rustc-check-cfg=cfg(ossl340)
  cargo:rerun-if-env-changed=X86_64_UNKNOWN_LINUX_GNU_OPENSSL_LIB_DIR
  X86_64_UNKNOWN_LINUX_GNU_OPENSSL_LIB_DIR unset
  cargo:rerun-if-env-changed=OPENSSL_LIB_DIR
  OPENSSL_LIB_DIR unset
  cargo:rerun-if-env-changed=X86_64_UNKNOWN_LINUX_GNU_OPENSSL_INCLUDE_DIR
  X86_64_UNKNOWN_LINUX_GNU_OPENSSL_INCLUDE_DIR unset
  cargo:rerun-if-env-changed=OPENSSL_INCLUDE_DIR
  OPENSSL_INCLUDE_DIR unset
  cargo:rerun-if-env-changed=X86_64_UNKNOWN_LINUX_GNU_OPENSSL_DIR
  X86_64_UNKNOWN_LINUX_GNU_OPENSSL_DIR unset
  cargo:rerun-if-env-changed=OPENSSL_DIR
  OPENSSL_DIR unset
  cargo:rerun-if-env-changed=OPENSSL_NO_PKG_CONFIG
  cargo:rerun-if-env-changed=PKG_CONFIG_x86_64-unknown-linux-gnu
  cargo:rerun-if-env-changed=PKG_CONFIG_x86_64_unknown_linux_gnu
  cargo:rerun-if-env-changed=HOST_PKG_CONFIG
  cargo:rerun-if-env-changed=PKG_CONFIG
  cargo:rerun-if-env-changed=OPENSSL_STATIC
  cargo:rerun-if-env-changed=OPENSSL_DYNAMIC
  cargo:rerun-if-env-changed=PKG_CONFIG_ALL_STATIC
  cargo:rerun-if-env-changed=PKG_CONFIG_ALL_DYNAMIC
  cargo:rerun-if-env-changed=PKG_CONFIG_PATH_x86_64-unknown-linux-gnu
  cargo:rerun-if-env-changed=PKG_CONFIG_PATH_x86_64_unknown_linux_gnu
  cargo:rerun-if-env-changed=HOST_PKG_CONFIG_PATH
  cargo:rerun-if-env-changed=PKG_CONFIG_PATH
  cargo:rerun-if-env-changed=PKG_CONFIG_LIBDIR_x86_64-unknown-linux-gnu
  cargo:rerun-if-env-changed=PKG_CONFIG_LIBDIR_x86_64_unknown_linux_gnu
  cargo:rerun-if-env-changed=HOST_PKG_CONFIG_LIBDIR
  cargo:rerun-if-env-changed=PKG_CONFIG_LIBDIR
  cargo:rerun-if-env-changed=PKG_CONFIG_SYSROOT_DIR_x86_64-unknown-linux-gnu
  cargo:rerun-if-env-changed=PKG_CONFIG_SYSROOT_DIR_x86_64_unknown_linux_gnu
  cargo:rerun-if-env-changed=HOST_PKG_CONFIG_SYSROOT_DIR
  cargo:rerun-if-env-changed=PKG_CONFIG_SYSROOT_DIR


  Could not find openssl via pkg-config:

  pkg-config exited with status code 1
  > PKG_CONFIG_ALLOW_SYSTEM_CFLAGS=1 pkg-config --libs --cflags openssl

  The system library `openssl` required by crate `openssl-sys` was not found.
  The file `openssl.pc` needs to be installed and the PKG_CONFIG_PATH environment variable must contain its parent directory.
  The PKG_CONFIG_PATH environment variable is not set.

  HINT: if you have installed the library, try setting PKG_CONFIG_PATH to the directory containing `openssl.pc`.


  cargo:warning=Could not find directory of OpenSSL installation, and this `-sys` crate cannot proceed without this knowledge. If OpenSSL is installed and this crate had trouble finding it,  you can set the `OPENSSL_DIR` environment variable for the compilation process. See stderr section below for further information.

  --- stderr


  Could not find directory of OpenSSL installation, and this `-sys` crate cannot
  proceed without this knowledge. If OpenSSL is installed and this crate had
  trouble finding it,  you can set the `OPENSSL_DIR` environment variable for the
  compilation process.

  Make sure you also have the development packages of openssl installed.
  For example, `libssl-dev` on Ubuntu or `openssl-devel` on Fedora.

  If you're in a situation where you think the directory *should* be found
  automatically, please open a bug at https://github.com/sfackler/rust-openssl
  and include information about your system as well as this message.

  $HOST = x86_64-unknown-linux-gnu
  $TARGET = x86_64-unknown-linux-gnu
  openssl-sys = 0.9.107


[1m[33mwarning[0m[1m:[0m build failed, waiting for other jobs to finish...
```

### Additional context

Straightforward build fail, I'm not aware of any additional context needed here.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.35, NixOS, 25.11 (Xantusia), 25.11pre825947.833775e5731d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/6sr5hn1fddzbw68g15r1hnv38c6cp8yj-nixos/nixos`

### Notify maintainers

@malob 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/423354
