From: "youwen5" <youwen5@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zen-browser: init at 1.0.1-a.22
Date: Sat, 12 Oct 2024 22:53:55 +0000
Message-ID: <347222.c2408724404@nixpkgs.nixlore.dev>
In-Reply-To: <347222@nixpkgs.nixlore.dev>
References: <347222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347222#issuecomment-2408724404
X-GitHub-Login: youwen5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to get it building by removing widevine support and unsupported flags in `preConfigure` but it fails during compilation.

```bash
    sed -i 's/x86-\(64\|64-v3\)/native/g' ./configs/linux/mozconfig
    sed -i 's/x86_64-pc-linux/aarch64-linux-gnu/g' ./configs/linux/mozconfig
    # echo "ac_add_options --with-libclang-path=/usr/lib64" >> ./configs/linux/mozconfig

    # widevine must be disabled on aarch64
    sed -i '/--enable-eme/s/^/# /' ./configs/common/mozconfig

    sed -i '/--enable-wasm-avx/s/^/# /' ./configs/linux/mozconfig
    sed -i '/-msse3/d' ./configs/linux/mozconfig
    sed -i '/-mssse3/d' ./configs/linux/mozconfig
    sed -i '/-msse4.1/d' ./configs/linux/mozconfig
    sed -i '/-mavx/d' ./configs/linux/mozconfig
    sed -i '/-mavx2/d' ./configs/linux/mozconfig
    sed -i '/-mfma/d' ./configs/linux/mozconfig
    sed -i '/-maes/d' ./configs/linux/mozconfig
    sed -i '/-mpopcnt/d' ./configs/linux/mozconfig
    sed -i '/-mpclmul/d' ./configs/linux/mozconfig
    sed -i '/+avx2/d' ./configs/linux/mozconfig
    sed -i '/+sse4.1/d' ./configs/linux/mozconfig

```

```
zen-browser-unwrapped> 00:05:19 error: could not compile `style` (lib)
zen-browser-unwrapped> 00:05:19 Caused by:
zen-browser-unwrapped> 00:05:19   process didn't exit successfully: `/nix/store/1b35qfalqp7jdwhd2642cki5b29mlg9w-rustc-wrapper-1.80.1/bin/rustc --crate-n
ame style --edition=2018 servo/components/style/lib.rs --error-format=json --json=diagnostic-rendered-ansi,artifacts,future-incompat --crate-type lib --e
mit=dep-info,metadata,link -C opt-level=3 -C panic=abort -C embed-bitcode=no --cfg 'feature="bindgen"' --cfg 'feature="gecko"' --cfg 'feature="mozbuild"'
 --cfg 'feature="nsstring"' --cfg 'feature="regex"' --cfg 'feature="serde"' --cfg 'feature="toml"' --check-cfg 'cfg(docsrs)' --check-cfg 'cfg(feature, va
lues("bindgen", "encoding_rs", "gecko", "gecko_debug", "gecko_refcount_logging", "markup5ever", "mozbuild", "nsstring", "regex", "serde", "servo", "servo
_atoms", "servo_config", "string_cache", "toml", "url"))' -C metadata=05d63adf886febb4 -C extra-filename=-05d63adf886febb4 --out-dir /build/source/engine
/obj-aarch64-unknown-linux-gnu/instrumented/aarch64-unknown-linux-gnu/release/deps --target aarch64-unknown-linux-gnu -C linker=/build/source/engine/buil
d/cargo-linker -C strip=debuginfo -L dependency=/build/source/engine/obj-aarch64-unknown-linux-gnu/instrumented/aarch64-unknown-linux-gnu/release/deps -L
 dependency=/build/source/engine/obj-aarch64-unknown-linux-gnu/instrumented/release/deps --extern app_units=/build/source/engine/obj-aarch64-unknown-linu
x-gnu/instrumented/aarch64-unknown-linux-gnu/release/deps/libapp_units-e08f9888507d7006.rmeta --extern arrayvec=/build/source/engine/obj-aarch64-unknown-
linux-gnu/instrumented/aarch64-unknown-linux-gnu/release/deps/libarrayvec-1c4de2b8bdd5ea6b.rmeta --extern atomic_refcell=/build/source/engine/obj-aarch64
-unknown-linux-gnu/instrumented/aarch64-unknown-linux-gnu/release/deps/libatomic_refcell-a3f2ea9c509e57ce.rmeta --extern bitflags=/build/source/engine/ob
j-aarch64-unknown-linux-gnu/instrumented/aarch64-unknown-linux-gnu/release/deps/libbitflags-e5942d1ba3ee6f22.rmeta --extern byteorder=/build/source/engin
e/obj-aarch64-unknown-linux-gnu/instrumented/aarch64-unknown-linux-gnu/release/deps/libbyteorder-62994f8f132bcc2a.rmeta --extern cssparser=/build/source/
engine/obj-aarch64-unknown-linux-gnu/instrumented/aarch64-unknown-linux-gnu/release/deps/libcssparser-91e215997305b27b.rmeta --extern derive_more=/build/
source/engine/obj-aarch64-unknown-linux-gnu/instrumented/aarch64-unknown-linux-gnu/release/deps/libderive_more-815c024c1fdefce4.rmeta --extern dom=/build
/source/engine/obj-aarch64-unknown-linux-gnu/instrumented/aarch64-unknown-linux-gnu/release/deps/libdom-b5948df96f57563e.rmeta --extern euclid=/build/sou
rce/engine/obj-aarch64-unknown-linux-gnu/instrumented/aarch64-unknown-linux-gnu/release/deps/libeuclid-107779ff2b078595.rmeta --extern fxhash=/build/sour
ce/engine/obj-aarch64-unknown-linux-gnu/instrumented/aarch64-unknown-linux-gnu/release/deps/libfxhash-1eb0b05dbec7e0a4.rmeta --extern gecko_profiler=/bui
ld/source/engine/obj-aarch64-unknown-linux-gnu/instrumented/aarch64-unknown-linux-gnu/release/deps/libgecko_profiler-027b66a329eae7f4.rmeta --extern icu_
segmenter=/build/source/engine/obj-aarch64-unknown-linux-gnu/instrumented/aarch64-unknown-linux-gnu/release/deps/libicu_segmenter-31f6473df0e1df0e.rmeta 
--extern indexmap=/build/source/engine/obj-aarch64-unknown-linux-gnu/instrumented/aarch64-unknown-linux-gnu/release/deps/libindexmap-0f9b177c4a56415f.rme
ta --extern itertools=/build/source/engine/obj-aarch64-unknown-linux-gnu/instrumented/aarch64-unknown-linux-gnu/release/deps/libitertools-e478eb33b3bce49
2.rmeta --extern itoa=/build/source/engine/obj-aarch64-unknown-linux-gnu/instrumented/aarch64-unknown-linux-gnu/release/deps/libitoa-c785efc46d5805db.rme
ta --extern lazy_static=/build/source/engine/obj-aarch64-unknown-linux-gnu/instrumented/aarch64-unknown-linux-gnu/release/deps/liblazy_static-74ae5973cd3
4bc9b.rmeta --extern log=/build/source/engine/obj-aarch64-unknown-linux-gnu/instrumented/aarch64-unknown-linux-gnu/release/deps/liblog-4a603a1861f2db7b.r
meta --extern malloc_size_of=/build/source/engine/obj-aarch64-unknown-linux-gnu/instrumented/aarch64-unknown-linux-gnu/release/deps/libmalloc_size_of-f39
25fe4dc528f28.rmeta --extern malloc_size_of_derive=/build/source/engine/obj-aarch64-unknown-linux-gnu/instrumented/release/deps/libmalloc_size_of_derive-
5a099b681516b12a.so --extern matches=/build/source/engine/obj-aarch64-unknown-linux-gnu/instrumented/aarch64-unknown-linux-gnu/release/deps/libmatches-88
64aa9fc90c2334.rmeta --extern debug_unreachable=/build/source/engine/obj-aarch64-unknown-linux-gnu/instrumented/aarch64-unknown-linux-gnu/release/deps/li
bdebug_unreachable-9cd8689a43f2415a.rmeta --extern nsstring=/build/source/engine/obj-aarch64-unknown-linux-gnu/instrumented/aarch64-unknown-linux-gnu/rel
ease/deps/libnsstring-acfe3b5ac45b5cd9.rmeta --extern num_derive=/build/source/engine/obj-aarch64-unknown-linux-gnu/instrumented/release/deps/libnum_deri
ve-54dda2c893870bcd.so --extern num_integer=/build/source/engine/obj-aarch64-unknown-linux-gnu/instrumented/aarch64-unknown-linux-gnu/release/deps/libnum
_integer-b81f8dde5beaa951.rmeta --extern num_traits=/build/source/engine/obj-aarch64-unknown-linux-gnu/instrumented/aarch64-unknown-linux-gnu/release/dep
s/libnum_traits-9eb7f02bff1946b7.rmeta --extern num_cpus=/build/source/engine/obj-aarch64-unknown-linux-gnu/instrumented/aarch64-unknown-linux-gnu/releas
e/deps/libnum_cpus-58e03b7087ecbcab.rmeta --extern parking_lot=/build/source/engine/obj-aarch64-unknown-linux-gnu/instrumented/aarch64-unknown-linux-gnu/
release/deps/libparking_lot-bdbb2a81bc14d142.rmeta --extern precomputed_hash=/build/source/engine/obj-aarch64-unknown-linux-gnu/instrumented/aarch64-unkn
own-linux-gnu/release/deps/libprecomputed_hash-2915635ac3bb6b7f.rmeta --extern rayon=/build/source/engine/obj-aarch64-unknown-linux-gnu/instrumented/aarc
h64-unknown-linux-gnu/release/deps/librayon-4a5e8a1a9e26e815.rmeta --extern rayon_core=/build/source/engine/obj-aarch64-unknown-linux-gnu/instrumented/aa
rch64-unknown-linux-gnu/release/deps/librayon_core-0628a49135d3dc55.rmeta --extern selectors=/build/source/engine/obj-aarch64-unknown-linux-gnu/instrumen
ted/aarch64-unknown-linux-gnu/release/deps/libselectors-67218f2a84de7b9f.rmeta --extern serde=/build/source/engine/obj-aarch64-unknown-linux-gnu/instrume
nted/aarch64-unknown-linux-gnu/release/deps/libserde-59b9bcaa99c2876f.rmeta --extern servo_arc=/build/source/engine/obj-aarch64-unknown-linux-gnu/instrum
ented/aarch64-unknown-linux-gnu/release/deps/libservo_arc-4ac17aee20ec32e3.rmeta --extern smallbitvec=/build/source/engine/obj-aarch64-unknown-linux-gnu/
instrumented/aarch64-unknown-linux-gnu/release/deps/libsmallbitvec-2d9bf22d9f7373ed.rmeta --extern smallvec=/build/source/engine/obj-aarch64-unknown-linu
x-gnu/instrumented/aarch64-unknown-linux-gnu/release/deps/libsmallvec-e037080405562917.rmeta --extern static_assertions=/build/source/engine/obj-aarch64-
unknown-linux-gnu/instrumented/aarch64-unknown-linux-gnu/release/deps/libstatic_assertions-24a5dac95be898cd.rmeta --extern static_prefs=/build/source/eng
ine/obj-aarch64-unknown-linux-gnu/instrumented/aarch64-unknown-linux-gnu/release/deps/libstatic_prefs-ee60bfeb84800830.rmeta --extern style_derive=/build
/source/engine/obj-aarch64-unknown-linux-gnu/instrumented/release/deps/libstyle_derive-2c873e7321d5f34f.so --extern style_traits=/build/source/engine/obj
-aarch64-unknown-linux-gnu/instrumented/aarch64-unknown-linux-gnu/release/deps/libstyle_traits-56f5a3685c7d1dc7.rmeta --extern thin_vec=/build/source/eng
ine/obj-aarch64-unknown-linux-gnu/instrumented/aarch64-unknown-linux-gnu/release/deps/libthin_vec-ac78de0f36979f67.rmeta --extern time=/build/source/engi
ne/obj-aarch64-unknown-linux-gnu/instrumented/aarch64-unknown-linux-gnu/release/deps/libtime-62c3daf367cad4d7.rmeta --extern to_shmem=/build/source/engin
e/obj-aarch64-unknown-linux-gnu/instrumented/aarch64-unknown-linux-gnu/release/deps/libto_shmem-5df8253a4382ce8b.rmeta --extern to_shmem_derive=/build/so
urce/engine/obj-aarch64-unknown-linux-gnu/instrumented/release/deps/libto_shmem_derive-7fe9d3b0ae74b82f.so --extern uluru=/build/source/engine/obj-aarch6
4-unknown-linux-gnu/instrumented/aarch64-unknown-linux-gnu/release/deps/libuluru-ea656053c9a76647.rmeta --extern unicode_bidi=/build/source/engine/obj-aa
rch64-unknown-linux-gnu/instrumented/aarch64-unknown-linux-gnu/release/deps/libunicode_bidi-3b987036d2b04876.rmeta --extern void=/build/source/engine/obj
-aarch64-unknown-linux-gnu/instrumented/aarch64-unknown-linux-gnu/release/deps/libvoid-15a7e363c30af7c9.rmeta -C debuginfo=2 --cap-lints warn -Cembed-bit
code=yes -C codegen-units=1` (signal: 9, SIGKILL: kill)
```
