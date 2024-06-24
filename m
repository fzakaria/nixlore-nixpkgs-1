From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: bcachefs-tools fails to cross-compile
Date: Mon, 24 Jun 2024 18:04:45 +0000
Message-ID: <283926.c2187125240@nixpkgs.nixlore.dev>
In-Reply-To: <283926@nixpkgs.nixlore.dev>
References: <283926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/283926#issuecomment-2187125240
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/koverstreet/bcachefs-tools/pull/305

Applying that patch and adding
```nix
env = {
  CARGO_BUILD_TARGET = stdenv.hostPlatform.rust.rustcTargetSpec;
  "CARGO_TARGET_${stdenv.hostPlatform.rust.cargoEnvVarTarget}_LINKER" = "${stdenv.cc.targetPrefix}cc";
};
```

The build now fails at

```
bcachefs-tools-aarch64-unknown-linux-gnu>    Compiling bch_bindgen v0.1.0 (/build/source/bch_bindgen)
bcachefs-tools-aarch64-unknown-linux-gnu> warning: `extern` block uses type `[u64; 4]`, which is not FFI-safe
bcachefs-tools-aarch64-unknown-linux-gnu>     --> /build/source/target/aarch64-unknown-linux-gnu/release/build/bch_bindgen-097f3060935d3365/out/bcachefs.rs:4780:15
bcachefs-tools-aarch64-unknown-linux-gnu>      |
bcachefs-tools-aarch64-unknown-linux-gnu> 4780 |         arg1: va_list,
bcachefs-tools-aarch64-unknown-linux-gnu>      |               ^^^^^^^ not FFI-safe
bcachefs-tools-aarch64-unknown-linux-gnu>      |
bcachefs-tools-aarch64-unknown-linux-gnu>      = help: consider passing a pointer to the array
bcachefs-tools-aarch64-unknown-linux-gnu>      = note: passing raw arrays by value is not FFI-safe
bcachefs-tools-aarch64-unknown-linux-gnu>      = note: `#[warn(improper_ctypes)]` on by default
bcachefs-tools-aarch64-unknown-linux-gnu> warning: `bch_bindgen` (lib) generated 1 warning
bcachefs-tools-aarch64-unknown-linux-gnu>     Finished `release` profile [optimized] target(s) in 13.38s
bcachefs-tools-aarch64-unknown-linux-gnu> Running phase: installPhase
bcachefs-tools-aarch64-unknown-linux-gnu> install flags: -j23 SHELL=/nix/store/agkxax48k35wdmkhmmija2i2sxg8i7ny-bash-5.2p26/bin/bash PREFIX=/nix/store/ljx4yxvxprlgif2h1yzaa8a66dnvvlpd-bcachefs-tools-aarch64-unknown-linux-gnu-1.7.0-unstable-2024-05-09 VERSI
ON=1.7.0-unstable-2024-05-09 INITRAMFS_DIR=/nix/store/ljx4yxvxprlgif2h1yzaa8a66dnvvlpd-bcachefs-tools-aarch64-unknown-linux-gnu-1.7.0-unstable-2024-05-09/etc/initramfs-tools PKGCONFIG_SERVICEDIR=\$\(out\)/lib/systemd/system PKGCONFIG_UDEVDIR=\$\(out\)/lib/
udev install
bcachefs-tools-aarch64-unknown-linux-gnu> install -m0755 -D fsck/bcachefsck_fail fsck/bcachefsck_all -t /nix/store/ljx4yxvxprlgif2h1yzaa8a66dnvvlpd-bcachefs-tools-aarch64-unknown-linux-gnu-1.7.0-unstable-2024-05-09/libexec
bcachefs-tools-aarch64-unknown-linux-gnu> warning: `/build/.cargo/config` is deprecated in favor of `config.toml`
bcachefs-tools-aarch64-unknown-linux-gnu> note: if you need to support cargo 1.38 or earlier, you can symlink `config` to `config.toml`
bcachefs-tools-aarch64-unknown-linux-gnu> install -m0644 -D fsck/bcachefsck_fail@.service fsck/bcachefsck@.service fsck/system-bcachefsck.slice fsck/bcachefsck_all_fail.service fsck/bcachefsck_all.service fsck/bcachefsck_all.timer -t /nix/store/ljx4yxvxprl
gif2h1yzaa8a66dnvvlpd-bcachefs-tools-aarch64-unknown-linux-gnu-1.7.0-unstable-2024-05-09/lib/systemd/system
bcachefs-tools-aarch64-unknown-linux-gnu> warning: `extern` block uses type `[u64; 4]`, which is not FFI-safe
bcachefs-tools-aarch64-unknown-linux-gnu>     --> /build/source/target/aarch64-unknown-linux-gnu/release/build/bch_bindgen-097f3060935d3365/out/bcachefs.rs:4780:15
bcachefs-tools-aarch64-unknown-linux-gnu>      |
bcachefs-tools-aarch64-unknown-linux-gnu> 4780 |         arg1: va_list,
bcachefs-tools-aarch64-unknown-linux-gnu>      |               ^^^^^^^ not FFI-safe
bcachefs-tools-aarch64-unknown-linux-gnu>      |
bcachefs-tools-aarch64-unknown-linux-gnu>      = help: consider passing a pointer to the array
bcachefs-tools-aarch64-unknown-linux-gnu>      = note: passing raw arrays by value is not FFI-safe
bcachefs-tools-aarch64-unknown-linux-gnu>      = note: `#[warn(improper_ctypes)]` on by default
bcachefs-tools-aarch64-unknown-linux-gnu> warning: `bch_bindgen` (lib) generated 1 warning
bcachefs-tools-aarch64-unknown-linux-gnu>     Finished `release` profile [optimized] target(s) in 0.03s
bcachefs-tools-aarch64-unknown-linux-gnu> install -m0755 -D target/release/bcachefs -t /nix/store/ljx4yxvxprlgif2h1yzaa8a66dnvvlpd-bcachefs-tools-aarch64-unknown-linux-gnu-1.7.0-unstable-2024-05-09/sbin
bcachefs-tools-aarch64-unknown-linux-gnu> install: cannot stat 'target/release/bcachefs': No such file or directory
bcachefs-tools-aarch64-unknown-linux-gnu> make: *** [Makefile:204: install] Error 1
```
