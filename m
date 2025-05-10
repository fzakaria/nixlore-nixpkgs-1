From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: legacyPackages.aarch64-darwin.pkgsStatic.rustPlatform.rust.rustc: fails to compile since 3730d8a308f94996a9ba7c7138ede69c1b9ac4ae
Date: Sat, 10 May 2025 19:31:56 +0000
Message-ID: <405969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/405969
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

`nix build .\#legacyPackages.aarch64-darwin.pkgsStatic.rustPlatform.rust.rustc` worked in `979daf34c8cacebcd917d540070b52a3c2b9b16e`, but the next bump at `3730d8a308f94996a9ba7c7138ede69c1b9ac4ae` is failing. See log.

### Steps to reproduce

Run `nix build .\#legacyPackages.aarch64-darwin.pkgsStatic.rustPlatform.rust.rustc` on the commit `3730d8a308f94996a9ba7c7138ede69c1b9ac4ae`.

### Expected behaviour

The package should build.

### Screenshots

_No response_

### Relevant log output
```console
error: Cannot build '/nix/store/0lfrh5xlv2b2za1b0bra0d1cvw9ac37v-arm64-apple-darwin-rustc-1.86.0.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/0575llmfv2k3cibfawxhh4qjq2ynsl59-arm64-apple-darwin-rustc-1.86.0
         /nix/store/54df3vd77pmfjmf8z1kd2684m56r34h4-arm64-apple-darwin-rustc-1.86.0-doc
         /nix/store/x1d17nx4446n33sbyw4l31xkb6wzwr0q-arm64-apple-darwin-rustc-1.86.0-man
       Last 25 log lines:
       >    Compiling clap_complete v4.5.37
       >    Compiling build_helper v0.1.0 (/private/tmp/nix-build-arm64-apple-darwin-rustc-1.86.0.drv-1/rustc-1.86.0-src/src/build_helper)
       > error: linking with `/nix/store/cnlg9wy3n9iv8pzy4bvb4579am8i1pc4-arm64-apple-darwin-clang-wrapper-19.1.7/bin/arm64-apple-darwin-clang` failed: exit status: 1
       >   |
       >   = note:  "/nix/store/cnlg9wy3n9iv8pzy4bvb4579am8i1pc4-arm64-apple-darwin-clang-wrapper-19.1.7/bin/arm64-apple-darwin-clang" "/private/tmp/nix-build-arm64-apple-darwin-rustc-1.86.0.drv-1/rustcvNMlr0/symbols.o" "<11 object files omitted>" "/private/tmp/nix-build-arm64-apple-darwin-rustc-1.86.0.drv-1/rustc-1.86.0-src/build/bootstrap/debug/deps/{liblibc-3e66c5281446f194.rlib}.rlib" "<sysroot>/lib/rustlib/aarch64-apple-darwin/lib/{libstd-*,libpanic_unwind-*,libobject-*,libmemchr-*,libaddr2line-*,libgimli-*,librustc_demangle-*,libstd_detect-*,libhashbrown-*,librustc_std_workspace_alloc-*,libminiz_oxide-*,libadler2-*,libunwind-*,libcfg_if-*,liblibc-*,liballoc-*,librustc_std_workspace_core-*,libcore-*,libcompiler_builtins-*}.rlib" "-liconv" "-lSystem" "-lc" "-lm" "-arch" "arm64" "-mmacosx-version-min=11.3.0" "-L" "/nix/store/9dwjxrl1dx29mhrk4fdxr36qq303s90a-xz-5.8.1/lib" "-o" "/private/tmp/nix-build-arm64-apple-darwin-rustc-1.86.0.drv-1/rustc-1.86.0-src/build/bootstrap/debug/deps/rustc-ca6e5b6e0bbd1c59" "-Wl,-dead_strip" "-nodefaultlibs"
       >   = note: some arguments are omitted. use `--verbose` to show all linker arguments
       >   = note: ld: warning: directory not found for option '-L/nix/store/xgnnwd7r3bblix2sxiy8f0p487w02xip-clang-19.1.7-lib/arm64-apple-darwin/lib'
       >           ld: library not found for -liconv
       >           clang: error: linker command failed with exit code 1 (use -v to see invocation)
       >
       >
       > error: could not compile `bootstrap` (bin "rustc") due to 1 previous error
       > warning: build failed, waiting for other jobs to finish...
       > error: linking with `/nix/store/cnlg9wy3n9iv8pzy4bvb4579am8i1pc4-arm64-apple-darwin-clang-wrapper-19.1.7/bin/arm64-apple-darwin-clang` failed: exit status: 1
       >   |
       >   = note:  "/nix/store/cnlg9wy3n9iv8pzy4bvb4579am8i1pc4-arm64-apple-darwin-clang-wrapper-19.1.7/bin/arm64-apple-darwin-clang" "/private/tmp/nix-build-arm64-apple-darwin-rustc-1.86.0.drv-1/rustcqMrftV/symbols.o" "<11 object files omitted>" "/private/tmp/nix-build-arm64-apple-darwin-rustc-1.86.0.drv-1/rustc-1.86.0-src/build/bootstrap/debug/deps/{libfd_lock-82b8995a4a45ddac.rlib,libbootstrap-f04ca09914b3bd0c.rlib,libtar-e00bccea395df9c3.rlib,libxattr-af82fc131dbc06de.rlib,librustix-ded459d3744180a8.rlib,libbitflags-4529ef805a1a9792.rlib,liberrno-d2ab01e1816fc11f.rlib,libfiletime-01178243fbfbbb87.rlib,libsemver-b43c608cca547540.rlib,libopener-0fe1b2285224b702.rlib,libhome-30e373865ab7874d.rlib,libcmake-47afa31fff479ffc.rlib,libcc-0d5bc81b5e2366e0.rlib,libshlex-bf79c606e8ca3d88.rlib,libtoml-8387d9752b72153c.rlib,libserde_json-1e6d3156df392b71.rlib,libitoa-34fda3f74237b417.rlib,libryu-3e3012450669fe88.rlib,libxz2-294151754260bfa3.rlib,liblzma_sys-2e2759071a468627.rlib,liblibc-3e66c5281446f194.rlib,libsha2-6aff3837ea776ba2.rlib,libcfg_if-cbd72c8cd5ac483f.rlib,libdigest-961b4f5e9a0df245.rlib,libblock_buffer-f004c403a65076e8.rlib,libcrypto_common-f9549430670328ce.rlib,libgeneric_array-7f4577864543f262.rlib,libtypenum-1670c57ca294a041.rlib,libclap_complete-290de1408993b8c5.rlib,libclap-bf7a40a0b5320217.rlib,libclap_builder-89bbe614ed2f39eb.rlib,libclap_lex-eb4bf6a01e0f03de.rlib,libanstyle-3b3677212e783d10.rlib,libignore-01c524f522fc045d.rlib,libwalkdir-9d1e30e0a90e883e.rlib,libsame_file-57e8f0992fcd64ee.rlib,libcrossbeam_deque-8c5ece66a2782f29.rlib,libcrossbeam_epoch-58b5e5a7ce1f843a.rlib,libcrossbeam_utils-7fb52240a5aad732.rlib,libglobset-15abed40786abc42.rlib,liblog-7d14a302eb674ca7.rlib,libregex_automata-823769221a3955b9.rlib,libregex_syntax-28577605743c1938.rlib,libbstr-410307ead288392e.rlib,libaho_corasick-ddc34424b8e19c85.rlib,libobject-b7bf0f2558aa3b90.rlib,libmemchr-4addbee39ad6e57a.rlib,libtermcolor-81896d316f1637db.rlib,libbuild_helper-b39d24d05d4aeb69.rlib,libserde-13d6e19df50835a2.rlib}.rlib" "<sysroot>/lib/rustlib/aarch64-apple-darwin/lib/{libstd-*,libpanic_unwind-*,libobject-*,libmemchr-*,libaddr2line-*,libgimli-*,librustc_demangle-*,libstd_detect-*,libhashbrown-*,librustc_std_workspace_alloc-*,libminiz_oxide-*,libadler2-*,libunwind-*,libcfg_if-*,liblibc-*,liballoc-*,librustc_std_workspace_core-*,libcore-*,libcompiler_builtins-*}.rlib" "-llzma" "-liconv" "-lSystem" "-lc" "-lm" "-arch" "arm64" "-mmacosx-version-min=11.3.0" "-L" "/nix/store/9dwjxrl1dx29mhrk4fdxr36qq303s90a-xz-5.8.1/lib" "-o" "/private/tmp/nix-build-arm64-apple-darwin-rustc-1.86.0.drv-1/rustc-1.86.0-src/build/bootstrap/debug/deps/bootstrap-108656882c0f677d" "-Wl,-dead_strip" "-nodefaultlibs"
       >   = note: some arguments are omitted. use `--verbose` to show all linker arguments
       >   = note: ld: warning: directory not found for option '-L/nix/store/xgnnwd7r3bblix2sxiy8f0p487w02xip-clang-19.1.7-lib/arm64-apple-darwin/lib'
       >           ld: library not found for -liconv
       >           clang: error: linker command failed with exit code 1 (use -v to see invocation)
       >
       >
       > error: could not compile `bootstrap` (bin "bootstrap") due to 1 previous error
       > failed to run: /nix/store/49ig825gp8cvdbz833h1pqk69rp7ddfg-cargo-1.86.0/bin/cargo build --manifest-path /private/tmp/nix-build-arm64-apple-darwin-rustc-1.86.0.drv-1/rustc-1.86.0-src/src/bootstrap/Cargo.toml -Zroot-dir=/private/tmp/nix-build-arm64-apple-darwin-rustc-1.86.0.drv-1/rustc-1.86.0-src --frozen
       > Build completed unsuccessfully in 0:00:12
       For full logs, run:
         nix log /nix/store/0lfrh5xlv2b2za1b0bra0d1cvw9ac37v-arm64-apple-darwin-rustc-1.86.0.drv
error: Cannot build '/nix/store/jdv8n7r894gvylm2l7wim9i53wn24580-arm64-apple-darwin-rustc-wrapper-1.86.0.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/9n6brzg4slbp74nmmaq5wrj908cfq9wb-arm64-apple-darwin-rustc-wrapper-1.86.0-man
         /nix/store/gq19q015vvps2kjngs4pxnkz7d0is220-arm64-apple-darwin-rustc-wrapper-1.86.0
         /nix/store/lkln1ljxbhflym2qff9y46p8pk2lghvm-arm64-apple-darwin-rustc-wrapper-1.86.0-doc
```
### Additional context

Here's my git bisect log (I excluded skips, since some of them were errant):
```
git bisect start
# status: waiting for both good and bad commits
# bad: [3730d8a308f94996a9ba7c7138ede69c1b9ac4ae] nixos/initrd-ssh: include sshd-auth binary in initrd (#404396)
git bisect bad 3730d8a308f94996a9ba7c7138ede69c1b9ac4ae
# status: waiting for good commit(s), bad commit known
# good: [979daf34c8cacebcd917d540070b52a3c2b9b16e] roddhjav-apparmor-rules: 0-unstable-2025-04-25 -> 0-unstable-2025-05-03
git bisect good 979daf34c8cacebcd917d540070b52a3c2b9b16e
# good: [19b56d8a3b93f0bed4ecd283cb79dc99c303044c] haskell-language-server: Enable hydra build for ghc 9.12
git bisect good 19b56d8a3b93f0bed4ecd283cb79dc99c303044c
# bad: [3604e05458e1d0d15c205c95890186b4566afbba] nodejs_24: disable two broken tests (#403974)
git bisect bad 3604e05458e1d0d15c205c95890186b4566afbba
# good: [71526b0da2a26238af659e1acbb1eb6489928a63] kore: use libpq 17
git bisect good 71526b0da2a26238af659e1acbb1eb6489928a63
# bad: [d74045199ea21fa0695d6e2e921347076080cecb] util-linux: fix build on Darwin (#402852)
git bisect bad d74045199ea21fa0695d6e2e921347076080cecb
# bad: [7bb4e7610348c80517e44f2a62a6bc8d250c365e] mise: fix eval
git bisect bad 7bb4e7610348c80517e44f2a62a6bc8d250c365e
# good: [5b1a814c1a2760a5abfc1f9549cfbc8728eb880d] haskellPackages.coinor-clp: disable flaky tests
git bisect good 5b1a814c1a2760a5abfc1f9549cfbc8728eb880d
# good: [675760c789867875582ad5caf02bb64da68ae28c] Merge master into staging-next
git bisect good 675760c789867875582ad5caf02bb64da68ae28c
# good: [a5154988dae95371b90575a7e8a791f106557bd9] re2: fix test timeouts
git bisect good a5154988dae95371b90575a7e8a791f106557bd9
# good: [531808ae70f284363a2a3dd83e18907722902f77] SDL2_image: 2.8.5 -> 2.8.8
git bisect good 531808ae70f284363a2a3dd83e18907722902f77
# good: [cd972edfe4dc28607d13616c4c3ad416fca8fa7f] postgresqlJitPackages.plv8: unbreak
git bisect good cd972edfe4dc28607d13616c4c3ad416fca8fa7f
# good: [cc1d31dab2731c04090b8b34534b69b423e32288] xorg.xorgserver: clean up apple_sdk stubs
git bisect good cc1d31dab2731c04090b8b34534b69b423e32288
# good: [18fcbf12931cc074648e8eb425842fc735482c16] libselinux: move ldflags to env
git bisect good 18fcbf12931cc074648e8eb425842fc735482c16
# good: [dac53d8db31c6b57d222f693afa7309a0762b029] Merge master into staging-next
git bisect good dac53d8db31c6b57d222f693afa7309a0762b029
# good: [2335f7a0be1cf44e014014f4ff2acc96d5acf8bc] zxing-cpp: 2.2.1 -> 2.3.0
git bisect good 2335f7a0be1cf44e014014f4ff2acc96d5acf8bc
# good: [8b988c2df6146e100a6e41b028a2ff83ea1d6336] gnutls: drop unused lzo dependency
git bisect good 8b988c2df6146e100a6e41b028a2ff83ea1d6336
# good: [1d315c8bb16cdcc8a8334ff0a28d32e63e2dae46] libapparmor: transfer maintenance to team
git bisect good 1d315c8bb16cdcc8a8334ff0a28d32e63e2dae46
# good: [fed5b5755b6cff7290f18337c7df0772f8686424] libsemanage: move to by-name
git bisect good fed5b5755b6cff7290f18337c7df0772f8686424
# good: [d56c597c63af45b34e16a1a2d37e72617e3e45e1] ocamlPackages.qcheck-multicoretests-util: 0.7 -> 0.8 (#397788)
git bisect good d56c597c63af45b34e16a1a2d37e72617e3e45e1
```
### System metadata

% nix run nixpkgs#nix-info -- -m
 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.4.0, macOS 15.4.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Determinate Nix 3.5.1) 2.28.3`
 - nixpkgs: `/nix/store/9239biv46qmqym6njxxzx9d8c957208x-source`

### Notify maintainers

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
GitHub: https://github.com/NixOS/nixpkgs/issues/405969
