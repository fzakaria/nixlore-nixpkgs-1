From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: link error `_dl_find_object@GLIBC_2.35` on aarch64 linux building rust project
Date: Fri, 13 Sep 2024 15:23:38 +0000
Message-ID: <341604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/341604
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
when building a rust program on aarch64 linux the linker errors out with
```
 note: /nix/store/f3k0rdhcd2cx57phx755c2xixgifw5m5-binutils-2.42/bin/ld: /nix/store/n06b8gzyhwn9acggacnzl4yypccn77wp-gcc-13.3.0-lib/lib/libgcc_s.so.1: undefined reference to `_dl_find_object@GLIBC_2.35'
          collect2: error: ld returned 1 exit status
```
this succeeds on aarch64 darwin and x64 linux.

### Steps To Reproduce
Steps to reproduce the behavior:
1. on aarch64 linux
```
nix-shell -p cargo pkg-config libudev-zero
cargo new linkerror
cd linkerror
cargo add serialport
cargo build
```
### Additional context

build log
```
   Compiling linkerror v0.1.0 (/home/reno/tmp/linkerror)
error: linking with `cc` failed: exit status: 1
  |
  = note: LC_ALL="C" PATH="/nix/store/q65z3ibdl1d0hidlzxgv13rkxbxsrxbj-rustc-1.80.1/lib/rustlib/aarch64-unknown-linux-gnu/bin:/nix/store/q65z3ibdl1d0hidlzxgv13rkxbxsrxbj-rustc-1.80.1/lib/rustlib/aarch64-unknown-linux-gnu/bin:/nix/store/q65z3ibdl1d0hidlzxgv13rkxbxsrxbj-rustc-1.80.1/lib/rustlib/aarch64-unknown-linux-gnu/bin:/nix/store/hfss2yv14awzjkfl66ic14wn7szf5spi-bash-interactive-5.2p32/bin:/nix/store/bkykjz2vxxhrq94qzsxwv8i4hypw9x0m-patchelf-0.15.0/bin:/nix/store/q1bas0gp3flgciliddhcwbz3ps1pdnb2-gcc-wrapper-13.3.0/bin:/nix/store/gvs1z5fzx12xp787ays1ncqlfgv3j1c8-gcc-13.3.0/bin:/nix/store/f6avack1dn0m6iyfb0szgnvwjngphia0-glibc-2.39-52-bin/bin:/nix/store/ssqdazslv2wjpybnk0pjwnpq0dfpa6q2-coreutils-9.5/bin:/nix/store/10yx22wk9pisky9n4apvj62gccpihjyz-binutils-wrapper-2.42/bin:/nix/store/f3k0rdhcd2cx57phx755c2xixgifw5m5-binutils-2.42/bin:/nix/store/hgycsvahrwxwkq56zj5by28pxwx9sfqh-cargo-1.80.1/bin:/nix/store/ssqdazslv2wjpybnk0pjwnpq0dfpa6q2-coreutils-9.5/bin:/nix/store/ybyw35n7g5zh89xhav28jgz6hwr2rdg4-findutils-4.10.0/bin:/nix/store/613s7ah6cg1146v8n5mpssnzrdd9pv2y-diffutils-3.10/bin:/nix/store/5ri0v39300yv8b17ywn1vab716cwj2wx-gnused-4.9/bin:/nix/store/fxf2s99x6hiaihxij4rah74x16d9svfl-gnugrep-3.11/bin:/nix/store/0wlv1bcjfjgncikkh68llwgg2ali8xf1-gawk-5.2.2/bin:/nix/store/jr0dq64jp1fkji0vbffx8swfnr7z9fw9-gnutar-1.35/bin:/nix/store/m4x7f54mvac4lfm58rpshb2wyc5f18v7-gzip-1.13/bin:/nix/store/gmi7jszbl7afpfy3lsdwi98qqn8imrxd-bzip2-1.0.8-bin/bin:/nix/store/56dkng4ym35pk4mcl3wkhccpv275a34c-gnumake-4.4.1/bin:/nix/store/8jind2ncd72hlzym9pghjjdj79fvqzv5-bash-5.2p32/bin:/nix/store/wzz8xkssnfcrfs5n80f6x6vslan4pvl9-patch-2.7.6/bin:/nix/store/6kw7h4yqp74ab7png3m31nsly9zsz8vq-xz-5.6.2-bin/bin:/nix/store/2c2jr3dbigh4wmaj7w36nwj9jf6m30rc-file-5.45/bin:/home/rob/.nix-profile/bin:/nix/var/nix/profiles/default/bin:/home/rob/.nix-profile/bin:/nix/var/nix/profiles/default/bin:/usr/local/bin:/usr/local/sbin:/bin:/sbin:/usr/bin:/usr/sbin:/snap/bin:/usr/games:/nix/store/1b35qfalqp7jdwhd2642cki5b29mlg9w-rustc-wrapper-1.80.1/bin" VSLANG="1033" "cc" "/tmp/rustc9PztKP/symbols.o" "/home/rob/tmp/linkerror/target/debug/deps/linkerror-836299985bcfd189.0e1g3ryza49miusabn0izayy8.rcgu.o" "/home/rob/tmp/linkerror/target/debug/deps/linkerror-836299985bcfd189.56f631nldxkshc2j3ewln2qqe.rcgu.o" "/home/rob/tmp/linkerror/target/debug/deps/linkerror-836299985bcfd189.63r5wxd15v7s1ayw0vgiqh9l9.rcgu.o" "/home/rob/tmp/linkerror/target/debug/deps/linkerror-836299985bcfd189.6s2dk4ot83bbo3qbxmmjybiwm.rcgu.o" "/home/rob/tmp/linkerror/target/debug/deps/linkerror-836299985bcfd189.baudcsj2qkbvpyys8q87lgcrq.rcgu.o" "/home/rob/tmp/linkerror/target/debug/deps/linkerror-836299985bcfd189.efzojs5yvq92r8teibezgh9d9.rcgu.o" "/home/rob/tmp/linkerror/target/debug/deps/linkerror-836299985bcfd189.767n4yixvywja2pxdzjoei0e9.rcgu.o" "-Wl,--as-needed" "-L" "/home/rob/tmp/linkerror/target/debug/deps" "-L" "/lib/aarch64-linux-gnu" "-L" "/nix/store/q65z3ibdl1d0hidlzxgv13rkxbxsrxbj-rustc-1.80.1/lib/rustlib/aarch64-unknown-linux-gnu/lib" "-Wl,-Bstatic" "/nix/store/q65z3ibdl1d0hidlzxgv13rkxbxsrxbj-rustc-1.80.1/lib/rustlib/aarch64-unknown-linux-gnu/lib/libstd-edd1fff1775c7817.rlib" "/nix/store/q65z3ibdl1d0hidlzxgv13rkxbxsrxbj-rustc-1.80.1/lib/rustlib/aarch64-unknown-linux-gnu/lib/libpanic_unwind-015cadf2c6167532.rlib" "/nix/store/q65z3ibdl1d0hidlzxgv13rkxbxsrxbj-rustc-1.80.1/lib/rustlib/aarch64-unknown-linux-gnu/lib/libobject-6436cf7ea7fb66cb.rlib" "/nix/store/q65z3ibdl1d0hidlzxgv13rkxbxsrxbj-rustc-1.80.1/lib/rustlib/aarch64-unknown-linux-gnu/lib/libmemchr-2aaec75786ed0486.rlib" "/nix/store/q65z3ibdl1d0hidlzxgv13rkxbxsrxbj-rustc-1.80.1/lib/rustlib/aarch64-unknown-linux-gnu/lib/libaddr2line-0462621d145efc89.rlib" "/nix/store/q65z3ibdl1d0hidlzxgv13rkxbxsrxbj-rustc-1.80.1/lib/rustlib/aarch64-unknown-linux-gnu/lib/libgimli-8cbd9897be944cc7.rlib" "/nix/store/q65z3ibdl1d0hidlzxgv13rkxbxsrxbj-rustc-1.80.1/lib/rustlib/aarch64-unknown-linux-gnu/lib/librustc_demangle-2be6ad81cb164057.rlib" "/nix/store/q65z3ibdl1d0hidlzxgv13rkxbxsrxbj-rustc-1.80.1/lib/rustlib/aarch64-unknown-linux-gnu/lib/libstd_detect-b6cc956713986969.rlib" "/nix/store/q65z3ibdl1d0hidlzxgv13rkxbxsrxbj-rustc-1.80.1/lib/rustlib/aarch64-unknown-linux-gnu/lib/libhashbrown-8fcf4a5e1f8c0c0c.rlib" "/nix/store/q65z3ibdl1d0hidlzxgv13rkxbxsrxbj-rustc-1.80.1/lib/rustlib/aarch64-unknown-linux-gnu/lib/librustc_std_workspace_alloc-a951f7d2f5b0577e.rlib" "/nix/store/q65z3ibdl1d0hidlzxgv13rkxbxsrxbj-rustc-1.80.1/lib/rustlib/aarch64-unknown-linux-gnu/lib/libminiz_oxide-73d934e6df27f128.rlib" "/nix/store/q65z3ibdl1d0hidlzxgv13rkxbxsrxbj-rustc-1.80.1/lib/rustlib/aarch64-unknown-linux-gnu/lib/libadler-23ba7bc21c2f56a1.rlib" "/nix/store/q65z3ibdl1d0hidlzxgv13rkxbxsrxbj-rustc-1.80.1/lib/rustlib/aarch64-unknown-linux-gnu/lib/libunwind-bdc64c7413023a5b.rlib" "/nix/store/q65z3ibdl1d0hidlzxgv13rkxbxsrxbj-rustc-1.80.1/lib/rustlib/aarch64-unknown-linux-gnu/lib/libcfg_if-32178d087be904df.rlib" "/nix/store/q65z3ibdl1d0hidlzxgv13rkxbxsrxbj-rustc-1.80.1/lib/rustlib/aarch64-unknown-linux-gnu/lib/liblibc-857174b4c826c558.rlib" "/nix/store/q65z3ibdl1d0hidlzxgv13rkxbxsrxbj-rustc-1.80.1/lib/rustlib/aarch64-unknown-linux-gnu/lib/liballoc-e33c08845481f361.rlib" "/nix/store/q65z3ibdl1d0hidlzxgv13rkxbxsrxbj-rustc-1.80.1/lib/rustlib/aarch64-unknown-linux-gnu/lib/librustc_std_workspace_core-9ba95344ad2ed518.rlib" "/nix/store/q65z3ibdl1d0hidlzxgv13rkxbxsrxbj-rustc-1.80.1/lib/rustlib/aarch64-unknown-linux-gnu/lib/libcore-89a4a2a9a206a4c0.rlib" "/nix/store/q65z3ibdl1d0hidlzxgv13rkxbxsrxbj-rustc-1.80.1/lib/rustlib/aarch64-unknown-linux-gnu/lib/libcompiler_builtins-7fad0d8ae1f9aa3f.rlib" "-Wl,-Bdynamic" "-lgcc_s" "-lutil" "-lrt" "-lpthread" "-lm" "-ldl" "-lc" "-Wl,--eh-frame-hdr" "-Wl,-z,noexecstack" "-L" "/nix/store/q65z3ibdl1d0hidlzxgv13rkxbxsrxbj-rustc-1.80.1/lib/rustlib/aarch64-unknown-linux-gnu/lib" "-o" "/home/rob/tmp/linkerror/target/debug/deps/linkerror-836299985bcfd189" "-Wl,--gc-sections" "-pie" "-Wl,-z,relro,-z,now" "-nodefaultlibs"
  = note: /nix/store/f3k0rdhcd2cx57phx755c2xixgifw5m5-binutils-2.42/bin/ld: /nix/store/n06b8gzyhwn9acggacnzl4yypccn77wp-gcc-13.3.0-lib/lib/libgcc_s.so.1: undefined reference to `_dl_find_object@GLIBC_2.35'
          collect2: error: ld returned 1 exit status
          
  = note: some `extern` functions couldn't be found; some native libraries may need to be installed or have their path specified
  = note: use the `-l` flag to specify native libraries to link
  = note: use the `cargo:rustc-link-lib` directive to specify the native libraries to link with Cargo (see https://doc.rust-lang.org/cargo/reference/build-scripts.html#rustc-link-lib)

error: could not compile `linkerror` (bin "linkerror") due to 1 previous error
```
### Notify maintainers

@alyssais

### Metadata
```console
 - system: `"aarch64-linux"`
 - host os: `Linux 5.10.120-tegra, Ubuntu, 20.04.6 LTS (Focal Fossa), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`

```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/341604
