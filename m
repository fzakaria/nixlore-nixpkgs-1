From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: veloren
Date: Sun, 30 Mar 2025 08:47:45 +0000
Message-ID: <394551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/394551
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce

`nix-shell -p veloren`

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/293348920

### Relevant log output
```console
Running phase: unpackPhase
unpacking source archive /nix/store/rwq2cprycd9fik9js9r988mip77bi7sv-source
source root is source
Executing cargoSetupPostUnpackHook
Finished cargoSetupPostUnpackHook
Running phase: patchPhase
applying patch /nix/store/vf8q9m1wgqs15sgwmxvg8qkyj9x2qjzp-fix-on-rust-stable.patch
patching file .cargo/config.toml (renamed from .cargo/config)
patching file Cargo.lock
patching file Cargo.toml
patching file client/i18n/src/error.rs
patching file rtsim/src/lib.rs
patching file rust-toolchain
patching file server/agent/src/lib.rs
patching file server/src/persistence/models.rs
patching file voxygen/src/credits.rs
patching file voxygen/src/hud/mod.rs
patching file voxygen/src/render/renderer/rain_occlusion_map.rs
patching file voxygen/src/render/renderer/shadow_map.rs
patching file voxygen/src/ui/widgets/mod.rs
patching file world/Cargo.toml
patching file world/src/site2/gen.rs
applying patch /nix/store/5rw7iji2gpvgiszy2dgn190bvi3539la-fix-assets-path.patch
patching file common/assets/src/lib.rs
fn main() {
  println!("cargo:rustc-check-cfg=cfg(nightly)");
  println!("cargo:rustc-cfg=nightly");
}
Executing cargoSetupPostPatchHook
Validating consistency between /build/source/Cargo.lock and /build/cargo-vendor-dir/Cargo.lock
Finished cargoSetupPostPatchHook
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
Running phase: buildPhase
Executing cargoBuildHook
cargoBuildHook flags: -j 2 --target x86_64-unknown-linux-gnu --offline --profile release --no-default-features --features=default-publish
     Locking 1 package to latest compatible version
      Adding specs-derive v0.4.1 (https://github.com/amethyst/specs.git?rev=4e2da1df29ee840baa9b936593c45592b7c9ae27#4e2da1df)
   Compiling proc-macro2 v1.0.79
   Compiling unicode-ident v1.0.12
   Compiling libc v0.2.153
   Compiling quote v1.0.35
   Compiling syn v2.0.53
   Compiling cfg-if v1.0.0
   Compiling autocfg v1.1.0
   Compiling serde v1.0.197
   Compiling once_cell v1.19.0
   Compiling getrandom v0.2.12
   Compiling version_check v0.9.4
   Compiling log v0.4.21
   Compiling crossbeam-utils v0.8.19
   Compiling ahash v0.8.11
   Compiling zerocopy v0.7.32
   Compiling smallvec v1.13.1
   Compiling either v1.10.0
   Compiling crossbeam-epoch v0.9.18
   Compiling serde_derive v1.0.197
   Compiling rayon-core v1.12.1
   Compiling crossbeam-deque v0.8.5
   Compiling rayon v1.9.0
   Compiling jobserver v0.1.28
   Compiling itoa v1.0.10
   Compiling thiserror v1.0.58
   Compiling cc v1.0.90
   Compiling bitflags v2.5.0
   Compiling thiserror-impl v1.0.58
   Compiling memchr v2.7.1
   Compiling num-traits v0.2.18
   Compiling allocator-api2 v0.2.16
   Compiling hashbrown v0.14.3
   Compiling bitflags v1.3.2
   Compiling pkg-config v0.3.30
   Compiling pin-project-lite v0.2.13
   Compiling equivalent v1.0.1
   Compiling indexmap v2.2.5
   Compiling rustix v0.38.32
   Compiling lazy_static v1.4.0
   Compiling linux-raw-sys v0.4.13
   Compiling tracing-core v0.1.32
   Compiling tracing-attributes v0.1.27
   Compiling scopeguard v1.2.0
   Compiling tracing v0.1.40
   Compiling crc32fast v1.4.0
   Compiling semver v1.0.22
   Compiling ppv-lite86 v0.2.17
   Compiling rustc-hash v1.1.0
   Compiling rand_core v0.6.4
   Compiling slab v0.4.9
   Compiling lock_api v0.4.11
   Compiling rand_chacha v0.3.1
   Compiling byteorder v1.5.0
   Compiling rand v0.8.5
   Compiling base64 v0.21.7
   Compiling hashbrown v0.13.2
   Compiling mio v0.8.11
   Compiling num_cpus v1.16.0
   Compiling futures-core v0.3.30
   Compiling heck v0.4.1
   Compiling anyhow v1.0.81
   Compiling arrayvec v0.7.4
   Compiling ryu v1.0.17
   Compiling ttf-parser v0.20.0
   Compiling paste v1.0.14
   Compiling memoffset v0.6.5
   Compiling ab_glyph_rasterizer v0.1.8
   Compiling syn v1.0.109
   Compiling futures-sink v0.3.30
   Compiling rustversion v1.0.14
   Compiling owned_ttf_parser v0.20.0
   Compiling ab_glyph v0.2.23
   Compiling slotmap v1.0.7
   Compiling bytes v1.5.0
   Compiling serde_json v1.0.114
   Compiling simd-adler32 v0.3.7
   Compiling adler v1.0.2
   Compiling typenum v1.17.0
   Compiling miniz_oxide v0.7.2
   Compiling num-integer v0.1.46
   Compiling bytemuck_derive v1.6.0
   Compiling generic-array v0.14.7
   Compiling dirs-sys-next v0.1.2
   Compiling bytemuck v1.15.0
   Compiling uuid v1.8.0
   Compiling bincode v1.3.3
   Compiling libloading v0.8.3
   Compiling flate2 v1.0.28
   Compiling fdeflate v0.3.4
   Compiling futures-channel v0.3.30
   Compiling aho-corasick v1.1.3
   Compiling futures-macro v0.3.30
   Compiling futures-io v0.3.30
   Compiling futures-task v0.3.30
   Compiling async-trait v0.1.78
   Compiling pin-utils v0.1.0
   Compiling regex-syntax v0.8.2
   Compiling futures-util v0.3.30
   Compiling regex-automata v0.4.6
   Compiling png v0.17.13
   Compiling directories-next v2.0.0
   Compiling socket2 v0.5.6
   Compiling parking_lot_core v0.9.9
   Compiling xml-rs v0.8.19
   Compiling regex v1.10.3
   Compiling wayland-scanner v0.29.5
   Compiling crypto-common v0.1.6
   Compiling block-buffer v0.10.4
   Compiling gimli v0.28.1
   Compiling cranelift-entity v0.104.2
   Compiling tokio-macros v2.2.0
   Compiling tinyvec_macros v0.1.1
   Compiling minimal-lexical v0.2.1
   Compiling target-lexicon v0.12.14
   Compiling siphasher v0.3.11
   Compiling phf_shared v0.11.2
   Compiling nom v7.1.3
   Compiling tinyvec v1.6.0
   Compiling tokio v1.36.0
   Compiling digest v0.10.7
   Compiling fxhash v0.2.1
   Compiling itertools v0.10.5
   Compiling cranelift-isle v0.104.2
   Compiling cpufeatures v0.2.12
   Compiling sha2 v0.10.8
   Compiling parking_lot v0.12.1
   Compiling nix v0.24.3
   Compiling ron v0.8.1
   Compiling wasmtime-versioned-export-macros v17.0.2
   Compiling filetime v0.2.23
   Compiling cranelift-codegen-shared v0.104.2
   Compiling percent-encoding v2.3.1
   Compiling leb128 v0.2.5
   Compiling unicode-width v0.1.11
   Compiling cranelift-codegen-meta v0.104.2
   Compiling phf_generator v0.11.2
   Compiling wayland-sys v0.29.5
   Compiling bumpalo v3.15.4
   Compiling io-lifetimes v2.0.3
   Compiling iana-time-zone v0.1.60
   Compiling static_assertions v1.1.0
   Compiling phf_codegen v0.11.2
   Compiling cranelift-codegen v0.104.2
   Compiling wasmparser v0.118.2
   Compiling phf v0.11.2
   Compiling parse-zoneinfo v0.3.0
   Compiling dlib v0.5.2
   Compiling spin v0.9.8
   Compiling xattr v1.3.1
   Compiling object v0.32.2
   Compiling arbitrary v1.3.2
   Compiling slice-group-by v0.3.1
   Compiling ahash v0.4.8
   Compiling macro_rules_attribute-proc_macro v0.1.3
   Compiling fnv v1.0.7
   Compiling macro_rules_attribute v0.1.3
   Compiling hashbrown v0.9.1
   Compiling regalloc2 v0.9.3
   Compiling cranelift-control v0.104.2
   Compiling wasmtime-types v17.0.2
   Compiling tar v0.4.40
   Compiling chrono-tz-build v0.2.1
   Compiling wasmparser v0.121.2
   Compiling tynm v0.1.10
   Compiling cranelift-bforest v0.104.2
   Compiling wayland-client v0.29.5
   Compiling shred-derive v0.7.0
   Compiling nougat-proc_macros v0.2.4
   Compiling rustc_version v0.4.0
   Compiling zstd-sys v2.0.9+zstd.1.5.5
   Compiling approx v0.5.1
   Compiling ring v0.17.8
   Compiling io-extras v0.18.1
   Compiling ipnet v2.9.0
   Compiling sync_file v0.2.7
   Compiling atomic_refcell v0.1.13
   Compiling jpeg-decoder v0.3.1
   Compiling color_quant v1.1.0
   Compiling image v0.24.9
   Compiling shred v0.16.1
   Compiling assets_manager v0.11.3
   Compiling vek v0.17.0
   Compiling wasmprinter v0.2.80
   Compiling nougat v0.2.4
   Compiling chrono-tz v0.8.6
   Compiling wayland-commons v0.29.5
   Compiling wavefront v0.2.3
   Compiling wasm-encoder v0.38.1
   Compiling dot_vox v5.1.1
   Compiling veloren-common-base v0.10.0 (/build/source/common/base)
   Compiling specs-derive v0.4.1 (https://github.com/amethyst/specs.git?rev=4e2da1df29ee840baa9b936593c45592b7c9ae27#4e2da1df)
   Compiling hibitset v0.6.4
   Compiling crossbeam-queue v0.3.11
   Compiling cap-primitives v2.0.1
   Compiling ambient-authority v0.0.2
   Compiling shrev v1.1.3
   Compiling tuple_utils v0.4.0
   Compiling scoped-tls v1.0.1
   Compiling vec_map v0.8.2
   Compiling wasmtime-component-util v17.0.2
   Compiling downcast-rs v1.2.0
   Compiling wasmtime-environ v17.0.2
   Compiling specs v0.20.0 (https://github.com/amethyst/specs.git?rev=4e2da1df29ee840baa9b936593c45592b7c9ae27#4e2da1df)
   Compiling veloren-common-assets v0.10.0 (/build/source/common/assets)
   Compiling fs-set-times v0.20.1
   Compiling chrono v0.4.35
   Compiling form_urlencoded v1.2.1
   Compiling wasmtime-fiber v17.0.2
   Compiling unicode-normalization v0.1.23
   Compiling wayland-protocols v0.29.5
   Compiling strum_macros v0.24.3
   Compiling veloren-common-i18n v0.1.0 (/build/source/common/i18n)
   Compiling ittapi-sys v0.4.0
   Compiling enum-map-derive v0.17.0
   Compiling serde_repr v0.1.18
   Compiling memoffset v0.9.0
   Compiling veloren-common v0.10.0 (/build/source/common)
   Compiling untrusted v0.9.0
   Compiling unicode-bidi v0.3.15
   Compiling maybe-owned v0.3.4
   Compiling arrayref v0.3.7
   Compiling zstd-safe v5.0.2+zstd.1.5.2
   Compiling enum-map v2.7.3
   Compiling strum v0.24.1
error[E0076]: SIMD vector's only field must be an array
    --> /build/cargo-vendor-dir/vek-0.17.0/src/vec.rs:3212:13
     |
3212 |             pub struct Vec2<T> { pub x:T, pub y:T }
     |             ^^^^^^^^^^^^^^^^^^   ------- not an array
...
3712 |     vec_impl_all_vecs!{simd #[repr(simd)] c #[repr(C)] repr_simd}
     |     ------------------------------------------------------------- in this macro invocation
     |
     = note: this error originates in the macro `vec_impl_all_vecs` (in Nightly builds, run with -Z macro-backtrace for more info)

error[E0076]: SIMD vector's only field must be an array
    --> /build/cargo-vendor-dir/vek-0.17.0/src/vec.rs:3348:13
     |
3348 |             pub struct Vec4<T> {
     |             ^^^^^^^^^^^^^^^^^^
3349 |                 pub x:T, pub y:T, pub z:T,
     |                 ------- not an array
...
3712 |     vec_impl_all_vecs!{simd #[repr(simd)] c #[repr(C)] repr_simd}
     |     ------------------------------------------------------------- in this macro invocation
     |
     = note: this error originates in the macro `vec_impl_all_vecs` (in Nightly builds, run with -Z macro-backtrace for more info)

error[E0076]: SIMD vector's only field must be an array
    --> /build/cargo-vendor-dir/vek-0.17.0/src/vec.rs:3565:13
     |
3565 |             pub struct Extent2<T> { pub w:T, pub h:T }
     |             ^^^^^^^^^^^^^^^^^^^^^   ------- not an array
...
3712 |     vec_impl_all_vecs!{simd #[repr(simd)] c #[repr(C)] repr_simd}
     |     ------------------------------------------------------------- in this macro invocation
     |
     = note: this error originates in the macro `vec_impl_all_vecs` (in Nightly builds, run with -Z macro-backtrace for more info)

error[E0076]: SIMD vector's only field must be an array
    --> /build/cargo-vendor-dir/vek-0.17.0/src/vec.rs:3589:13
     |
3589 |             pub struct Rgba<T> { pub r:T, pub g:T, pub b:T, pub a:T }
     |             ^^^^^^^^^^^^^^^^^^   ------- not an array
...
3712 |     vec_impl_all_vecs!{simd #[repr(simd)] c #[repr(C)] repr_simd}
     |     ------------------------------------------------------------- in this macro invocation
     |
     = note: this error originates in the macro `vec_impl_all_vecs` (in Nightly builds, run with -Z macro-backtrace for more info)

error[E0076]: SIMD vector's only field must be an array
   --> /build/cargo-vendor-dir/vek-0.17.0/src/quaternion.rs:132:9
    |
132 |         pub struct Quaternion<T> { pub x: T, pub y: T, pub z: T, pub w: T }
    |         ^^^^^^^^^^^^^^^^^^^^^^^^   -------- not an array
...
766 |     quaternion_complete_mod!(repr_simd #[repr(simd)]);
    |     ------------------------------------------------- in this macro invocation
    |
    = note: this error originates in the macro `quaternion_complete_mod` (in Nightly builds, run with -Z macro-backtrace for more info)

   Compiling wasmtime-runtime v17.0.2
   Compiling nix v0.25.1
   Compiling smithay-client-toolkit v0.16.1
   Compiling ordered-float v3.9.2
   Compiling num-derive v0.4.2
For more information about this error, try `rustc --explain E0076`.
error: could not compile `vek` (lib) due to 5 previous errors
warning: build failed, waiting for other jobs to finish...
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.20, NixOS, 25.05 (Warbler), 25.05.20250327.5e5402e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - channels(root): `""`
 - nixpkgs: `/nix/store/xb087rbbnw0fdmx86s8wm86rh7da5afi-source`

### Notify maintainers

@rnhmjoj @tomodachi94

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
GitHub: https://github.com/NixOS/nixpkgs/issues/394551
