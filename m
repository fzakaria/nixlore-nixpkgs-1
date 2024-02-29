From: "avnik" <avnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Chromium fail to cross-compile to aarch64-linux
Date: Thu, 29 Feb 2024 17:19:46 +0000
Message-ID: <292364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292364
X-GitHub-Login: avnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
A clear and concise description of what the bug is.

### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix-build -A pkgsCross.aarch64-multiplatform.chromium -j1 --cores 16`
```
[13132/87811] STAMP obj/third_party/rust/read_fonts/v0_15/lib__rlib.inputs.stamp
[13133/87811] RUST obj/third_party/rust/qr_code/v2/lib/libqr_code_lib.rlib
FAILED: obj/third_party/rust/qr_code/v2/lib/libqr_code_lib.rlib 
"python3" "../../build/rust/rustc_wrapper.py" --rustc=../../../../nix/store/lwz6am0bjmsbb8fk8b5bca2wrvbalbq6-aarch64-unknown-linux-gnu-rustc-1.73.0/bin/rustc --depfile=obj/third_party/rust/qr_code/v2/lib/libqr_code_lib.rlib.d --rsp=obj/third_party/rust/qr_code/v2/lib/libqr_code_lib.rlib.rsp -- -Clinker="aarch64-unknown-linux-gnu-clang++" --crate-name qr_code ../../third_party/rust/chromium_crates_io/vendor/qr_code-2.0.0/src/lib.rs --crate-type rlib -Cmetadata=qr_code-2 --edition=2018 -Cforce-unwind-tables=no -Crelocation-model=pic -Zsplit-lto-unit -Clinker-plugin-lto=yes -Coverflow-checks=on -Cdefault-linker-libraries -Zdep-info-omit-d-target -Zmacro-backtrace -Zremap-cwd-prefix=. --color=always --target=aarch64-unknown-linux-gnu -Ccodegen-units=1 --cfg cr_rustc_revision=\"1.73.0\" -Copt-level=3 -Clinker-plugin-lto=yes --cap-lints=allow -Dunsafe_op_in_unsafe_fn --sysroot=prebuilt_rustc_sysroot --emit=dep-info=obj/third_party/rust/qr_code/v2/lib/libqr_code_lib.rlib.d,link -o obj/third_party/rust/qr_code/v2/lib/libqr_code_lib.rlib LDFLAGS RUSTENV OUT_DIR=../../../../../../out/Release/gen/third_party/rust/qr_code/v2/lib CARGO_PKG_AUTHORS=kennytm\ \<kennytm@gmail.com\>,\ Riccardo\ Casatta\ \<riccardo.casatta@gmail.com\> CARGO_PKG_VERSION=2.0.0 CARGO_PKG_NAME=qr_code CARGO_PKG_DESCRIPTION=QR\ code\ encoder\ in\ Rust,\ support\ structured\ append\ \(data\ in\ multiple\ qrcodes\) CARGO_MANIFEST_DIR=../../third_party/rust/qr_code/v2/lib/crate
error: Option 'sysroot' given more than once

[13134/87811] RUST obj/third_party/rust/font_types/v0_4/lib/libfont_types_lib.rlib
FAILED: obj/third_party/rust/font_types/v0_4/lib/libfont_types_lib.rlib 
"python3" "../../build/rust/rustc_wrapper.py" --rustc=../../../../nix/store/lwz6am0bjmsbb8fk8b5bca2wrvbalbq6-aarch64-unknown-linux-gnu-rustc-1.73.0/bin/rustc --depfile=obj/third_party/rust/font_types/v0_4/lib/libfont_types_lib.rlib.d --rsp=obj/third_party/rust/font_types/v0_4/lib/libfont_types_lib.rlib.rsp -- -Clinker="aarch64-unknown-linux-gnu-clang++" --crate-name font_types ../../third_party/rust/chromium_crates_io/vendor/font-types-0.4.2/src/lib.rs --crate-type rlib --cfg=feature=\"std\" -Cmetadata=font_types-0.4 --edition=2021 -Cforce-unwind-tables=no -Crelocation-model=pic -Zsplit-lto-unit -Clinker-plugin-lto=yes -Coverflow-checks=on -Cdefault-linker-libraries -Zdep-info-omit-d-target -Zmacro-backtrace -Zremap-cwd-prefix=. --color=always --target=aarch64-unknown-linux-gnu -Ccodegen-units=1 --cfg cr_rustc_revision=\"1.73.0\" -Copt-level=3 -Clinker-plugin-lto=yes --cap-lints=allow -Dunsafe_op_in_unsafe_fn --sysroot=prebuilt_rustc_sysroot --emit=dep-info=obj/third_party/rust/font_types/v0_4/lib/libfont_types_lib.rlib.d,link -o obj/third_party/rust/font_types/v0_4/lib/libfont_types_lib.rlib LDFLAGS RUSTENV OUT_DIR=../../../../../../out/Release/gen/third_party/rust/font_types/v0_4/lib CARGO_PKG_VERSION=0.4.2 CARGO_PKG_NAME=font-types CARGO_PKG_DESCRIPTION=Scalar\ types\ used\ in\ fonts. CARGO_MANIFEST_DIR=../../third_party/rust/font_types/v0_4/lib/crate
error: Option 'sysroot' given more than once

```
### Expected behavior
Expected to be built

### Notify maintainers
/cc @emilylange

### Additional context
Discovered while checking #292346 affecting on chromium as well, or not.

### Metadata
Reproduced on https://github.com/NixOS/nixpkgs/commit/9ed4811582532c2b3d3633fff422bd6061ed42f0 on release-23.11 branch

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/292364
