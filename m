From: "MisileLab" <MisileLab@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: tetrio-plus
Date: Fri, 01 Nov 2024 15:26:08 +0000
Message-ID: <352897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/352897
X-GitHub-Login: MisileLab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build *tetrio-desktop that enabled tetrio-plus*

### Build log
(actually it's wasm-bindgen log, and tetrio-plus [overrides version of wasm-bindgen-cli which has error](https://github.com/NixOS/nixpkgs/blob/174bbc8e1fd4a384346c6ffdfedc54cf48b1aa89/pkgs/by-name/te/tetrio-plus/package.nix#L32-L36))
```
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/1i9di4zcwik1g4djg10zh4932ff693fg-wasm-bindgen-cli-0.2.82.tar.gz
source root is wasm-bindgen-cli-0.2.82.tar.gz
Executing cargoSetupPostUnpackHook
unpacking source archive /nix/store/05bja2ryh0g6d5mpjq55qx4m32h9kc83-wasm-bindgen-cli-0.2.82-vendor.tar.gz
Finished cargoSetupPostUnpackHook
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Executing cargoSetupPostPatchHook
Validating consistency between /build/wasm-bindgen-cli-0.2.82.tar.gz/Cargo.lock and /build/wasm-bindgen-cli-0.2.82-vendor.tar.gz/Cargo.lock
Finished cargoSetupPostPatchHook
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Executing cargoBuildHook
cargoBuildHook flags: -j 16 --target x86_64-unknown-linux-gnu --offline --profile release
   Compiling autocfg v1.1.0
   Compiling libc v0.2.126
   Compiling cfg-if v1.0.0
   Compiling proc-macro2 v1.0.41
   Compiling quote v1.0.20
   Compiling unicode-ident v1.0.2
   Compiling syn v1.0.98
   Compiling crossbeam-utils v0.8.11
   Compiling once_cell v1.13.0
   Compiling log v0.4.17
   Compiling leb128 v0.2.5
   Compiling anyhow v1.0.58
   Compiling rayon-core v1.9.3
   Compiling scopeguard v1.1.0
   Compiling pkg-config v0.3.25
   Compiling cc v1.0.73
   Compiling memchr v2.5.0
   Compiling version_check v0.9.4
   Compiling either v1.7.0
   Compiling unicode-segmentation v1.9.0
   Compiling wasmparser v0.77.0
   Compiling serde_derive v1.0.140
   Compiling tinyvec_macros v0.1.0
   Compiling wit-schema-version v0.1.0
   Compiling serde v1.0.140
   Compiling tinyvec v1.6.0
   Compiling matches v0.1.9
   Compiling unicase v2.6.0
   Compiling memoffset v0.6.5
   Compiling crossbeam-epoch v0.9.10
   Compiling rayon v1.5.3
   Compiling heck v0.3.3
   Compiling num-traits v0.2.15
   Compiling num-integer v0.1.45
   Compiling crossbeam-channel v0.5.6
   Compiling safemem v0.3.3
   Compiling remove_dir_all v0.5.3
   Compiling httparse v1.7.1
   Compiling num_cpus v1.13.1
   Compiling getrandom v0.2.7
   Compiling mime_guess v2.0.4
   Compiling percent-encoding v2.1.0
   Compiling crossbeam-deque v0.8.2
   Compiling rand_core v0.6.3
   Compiling unicode-bidi v0.3.8
   Compiling fastrand v1.8.0
   Compiling serde_json v1.0.82
   Compiling ppv-lite86 v0.2.16
   Compiling libz-sys v1.1.8
   Compiling openssl-sys v0.9.75
   Compiling unicode-normalization v0.1.21
   Compiling curl-sys v0.4.56+curl-7.83.1
   Compiling tempfile v3.3.0
   Compiling form_urlencoded v1.0.1
   Compiling rand_chacha v0.3.1
   Compiling aho-corasick v0.7.18
   Compiling wit-parser v0.2.0
   Compiling wit-writer v0.2.0
   Compiling wasm-bindgen-shared v0.2.82
   Compiling idna v0.2.3
   Compiling regex-syntax v0.6.27
   Compiling ryu v1.0.10
   Compiling mime v0.3.16
   Compiling itoa v1.0.2
   Compiling rand v0.8.5
   Compiling chrono v0.4.19
   Compiling url v2.2.2
   Compiling buf_redux v0.8.4
   Compiling twoway v0.1.8
   Compiling wast v21.0.0
   Compiling chunked_transfer v1.4.0
   Compiling sha1_smol v1.0.0
   Compiling num_threads v0.1.6
   Compiling quick-error v1.2.3
   Compiling ascii v1.0.0
   Compiling byteorder v1.4.3
   Compiling wasmparser v0.59.0
   Compiling curl v0.4.44
   Compiling multipart v0.18.0
   Compiling base64 v0.9.3
   Compiling tiny_http v0.8.2
   Compiling regex v1.6.0
   Compiling time v0.3.11
   Compiling id-arena v2.2.1
   Compiling sha1 v0.6.1
   Compiling threadpool v1.8.1
   Compiling walrus-macro v0.19.0
   Compiling wit-validator v0.2.1
   Compiling socket2 v0.4.4
   Compiling filetime v0.2.17
   Compiling atty v0.2.14
   Compiling termcolor v1.1.3
   Compiling lazy_static v1.4.0
   Compiling humantime v2.1.0
   Compiling rustc-demangle v0.1.21
   Compiling base64 v0.13.0
   Compiling openssl-probe v0.1.5
   Compiling strsim v0.10.0
   Compiling env_logger v0.8.4
   Compiling walrus v0.19.0
   Compiling wit-text v0.8.0
   Compiling wasm-bindgen-wasm-conventions v0.2.82
   Compiling wasm-bindgen-threads-xform v0.2.82
   Compiling wasm-bindgen-wasm-interpreter v0.2.82
   Compiling wit-walrus v0.6.0
   Compiling wasm-bindgen-externref-xform v0.2.82
   Compiling wasm-bindgen-multi-value-xform v0.2.82
   Compiling docopt v1.1.1
   Compiling wasm-bindgen-cli-support v0.2.82
   Compiling rouille v3.5.0
   Compiling wasm-bindgen-cli v0.2.82 (/build/wasm-bindgen-cli-0.2.82.tar.gz)
error: older versions of the `wasm-bindgen` crate will be incompatible with future versions of Rust; please update to `wasm-bindgen` v0.2.88
  |
  = warning: this was previously accepted by the compiler but is being phased out; it will become a hard error in a future release!
  = note: for more information, see issue #71871 <https://github.com/rust-lang/rust/issues/71871>
  = note: `#[deny(wasm_c_abi)]` on by default

error: could not compile `wasm-bindgen-cli` (bin "wasm-bindgen") due to 2 previous errors
```
### Notify maintainers

@huantianad @wackbyte

### Metadata
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.11.5, NixOS, 24.11 (Vicuna), 24.11.20241029.4e9ddbc`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.9`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/z7nwbkp1kqj9502mzlqaxy9ijgxz9sah-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/352897
