From: "Adda0" <Adda0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zoxide: 0.9.4 -> 0.9.5
Date: Sat, 14 Sep 2024 15:02:48 +0000
Message-ID: <341840.c2351022809@nixpkgs.nixlore.dev>
In-Reply-To: <341840@nixpkgs.nixlore.dev>
References: <341840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341840#issuecomment-2351022809
X-GitHub-Login: Adda0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 341840` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- felix-fm

  6 packages built:

- tmuxPlugins.session-wizard
- tmuxPlugins.t-smart-tmux-session-manager
- vimPlugins.telescope-zoxide
- vimPlugins.zoxide-vim
- yazi
- zoxide

The package `felix-fm` failed build output:
```
$ git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0 pull/341840/head:refs/nixpkgs-review/1
$ git worktree add /home/adda/.cache/nixpkgs-review/pr-341840-5/nixpkgs 99f0ff6304ad7ce83c2ecfcb1210e0dafc045d68
Preparing worktree (detached HEAD 99f0ff6304ad)
Updating files: 100% (43229/43229), done.
HEAD is now at 99f0ff6304ad materialgram: 5.4.1.1 -> 5.5.4.1 (#341458)
$ nix-env --extra-experimental-features no-url-literals --option system x86_64-linux -f <nixpkgs> --nix-path nixpkgs=/home/adda/.cache/nixpkgs-review/pr-341840-5/nixpkgs nixpkgs-overlays=/tmp/tmpx516xymh -qaP --xml --out-path --show-trace --no-allow-import-from-derivation
$ git merge --no-commit --no-ff afcb3b8364caf3bfdb4b4221e04f09814c97f1aa
Automatic merge went well; stopped before committing as requested
$ nix-env --extra-experimental-features no-url-literals --option system x86_64-linux -f <nixpkgs> --nix-path nixpkgs=/home/adda/.cache/nixpkgs-review/pr-341840-5/nixpkgs nixpkgs-overlays=/tmp/tmpx516xymh -qaP --xml --out-path --show-trace --no-allow-import-from-derivation --meta
7 packages updated:
felix tmuxplugin-session-wizard tmuxplugin-t-smart-tmux-session-manager vimplugin-telescope-zoxide vimplugin-zoxide.vim yazi zoxide (0.9.4 → 0.9.5)

$ nom build --file /nix/store/91lyr23g6kwys4lrjnyvhg5qn626wzny-nixpkgs-review-2.10.5/lib/python3.12/site-packages/nixpkgs_review/nix/review-shell.nix --nix-path 'nixpkgs=/home/adda/.cache/nixpkgs-review/pr-341840-5/nixpkgs nixpkgs-overlays=/tmp/tmpx516xymh' --extra-experimental-features 'nix-command no-url-literals' --no-link --keep-going --no-allow-import-from-derivation --option build-use-sandbox relaxed --argstr system x86_64-linux --argstr nixpkgs-path /home/adda/.cache/nixpkgs-review/pr-341840-5/nixpkgs --argstr nixpkgs-config-path /tmp/tmptns45taq.nix --argstr attrs-path /home/adda/.cache/nixpkgs-review/pr-341840-5/attrs.nix
these 2 derivations will be built:
  /nix/store/wimrxbddkvxgwxhziazgw6kz06cx85r1-felix-2.13.0.drv
  /nix/store/1xlim010q9pxy85ns0x6k450iarypqm5-review-shell.drv
felix> building '/nix/store/wimrxbddkvxgwxhziazgw6kz06cx85r1-felix-2.13.0.drv'
felix> Running phase: unpackPhase
felix> unpacking source archive /nix/store/vi15pdwwyr3vv9gk1f0ijfm1z6qh5csc-source
felix> source root is source
felix> Executing cargoSetupPostUnpackHook
felix> unpacking source archive /nix/store/75r8apjg43y9w033z6v9npb7q7cghvv1-felix-2.13.0-vendor.tar.gz
felix> Finished cargoSetupPostUnpackHook
felix> Running phase: patchPhase
felix> applying patch /nix/store/qn3hkm81dhqwn29l8vgl0656v4pz24mw-update-cargo.lock-for-2.13.0.patch
felix> patching file Cargo.lock
felix> Executing cargoSetupPostPatchHook
felix> Validating consistency between /build/source/Cargo.lock and /build/felix-2.13.0-vendor.tar.gz/Cargo.lock
felix> Finished cargoSetupPostPatchHook
felix> Running phase: updateAutotoolsGnuConfigScriptsPhase
felix> Running phase: configurePhase
felix> Running phase: buildPhase
felix> Executing cargoBuildHook
felix> ++ env CC_X86_64_UNKNOWN_LINUX_GNU=/nix/store/zznja5f8v3jafffyah1rk46vpfcn38dv-gcc-wrapper-13.3.0/bin/cc CXX_X86_64_UNKNOWN_LINUX_GNU=/nix/store/zznja5f8v3jafffyah1rk46vpfcn38dv-gcc-wrapper-13.3.0/bin/c++ CARGO_TARGET_X86_64_UNKNOWN_LINUX_GNU_LINKER=/nix/store/zznja5f8v3jafffyah1rk46vpfcn38dv-gcc-wrapper-13.3.0/bin/cc CC_X86_64_UNKNOWN_LINUX_GNU=/nix/store/zznja5f8v3jafffyah1rk46vpfcn38dv-gcc-wrapper-13.3.0/bin/cc CXX_X86_64_UNKNOWN_LINUX_GNU=/nix/store/zznja5f8v3jafffyah1rk46vpfcn38dv-gcc-wrapper-13.3.0/bin/c++ CARGO_TARGET_X86_64_UNKNOWN_LINUX_GNU_LINKER=/nix/store/zznja5f8v3jafffyah1rk46vpfcn38dv-gcc-wrapper-13.3.0/bin/cc CARGO_BUILD_TARGET=x86_64-unknown-linux-gnu HOST_CC=/nix/store/zznja5f8v3jafffyah1rk46vpfcn38dv-gcc-wrapper-13.3.0/bin/cc HOST_CXX=/nix/store/zznja5f8v3jafffyah1rk46vpfcn38dv-gcc-wrapper-13.3.0/bin/c++ cargo build -j 16 --target x86_64-unknown-linux-gnu --offline --profile release --features=zstd/pkg-config
felix> warning: `/build/.cargo/config` is deprecated in favor of `config.toml`
felix> note: if you need to support cargo 1.38 or earlier, you can symlink `config` to `config.toml`
felix> warning: `/build/.cargo/config` is deprecated in favor of `config.toml`
felix> note: if you need to support cargo 1.38 or earlier, you can symlink `config` to `config.toml`
felix>    Compiling libc v0.2.153
felix>    Compiling pkg-config v0.3.29
felix>    Compiling version_check v0.9.4
felix>    Compiling typenum v1.17.0
felix>    Compiling autocfg v1.1.0
felix>    Compiling cfg-if v1.0.0
felix>    Compiling subtle v2.5.0
felix>    Compiling proc-macro2 v1.0.78
felix>    Compiling unicode-ident v1.0.12
felix>    Compiling vcpkg v0.2.15
felix>    Compiling log v0.4.20
felix>    Compiling tinyvec_macros v0.1.1
felix>    Compiling cpufeatures v0.2.12
felix>    Compiling bitflags v2.4.2
felix>    Compiling powerfmt v0.2.0
felix>    Compiling tinyvec v1.6.0
felix>    Compiling rustix v0.38.31
felix>    Compiling zstd-safe v5.0.2+zstd.1.5.2
felix>    Compiling parking_lot_core v0.9.9
felix>    Compiling itoa v1.0.10
felix>    Compiling crc32fast v1.3.2
felix>    Compiling time-core v0.1.2
felix>    Compiling num-conv v0.1.0
felix>    Compiling signal-hook v0.3.17
felix>    Compiling deranged v0.3.11
felix>    Compiling zstd-safe v6.0.6
felix>    Compiling rand_core v0.6.4
felix>    Compiling generic-array v0.14.7
felix>    Compiling lock_api v0.4.11
felix>    Compiling time-macros v0.2.17
felix>    Compiling num-traits v0.2.17
felix>    Compiling memoffset v0.7.1
felix>    Compiling linux-raw-sys v0.4.13
felix>    Compiling smallvec v1.13.1
felix>    Compiling serde v1.0.196
felix>    Compiling num_threads v0.1.6
felix>    Compiling adler v1.0.2
felix>    Compiling percent-encoding v2.3.1
felix>    Compiling scopeguard v1.2.0
felix>    Compiling unicode-bidi v0.3.15
felix>    Compiling base64ct v1.6.0
felix>    Compiling form_urlencoded v1.2.1
felix>    Compiling miniz_oxide v0.7.1
felix>    Compiling quote v1.0.35
felix>    Compiling syn v2.0.48
felix>    Compiling unicode-normalization v0.1.22
felix>    Compiling password-hash v0.4.2
felix>    Compiling jobserver v0.1.27
felix>    Compiling byteorder v1.5.0
felix>    Compiling crc-catalog v2.4.0
felix>    Compiling bitflags v1.3.2
felix>    Compiling option-ext v0.2.0
felix>    Compiling hashbrown v0.14.3
felix>    Compiling equivalent v1.0.1
felix>    Compiling cc v1.0.83
felix>    Compiling flate2 v1.0.28
felix>    Compiling crc v3.0.1
felix>    Compiling same-file v1.0.6
felix>    Compiling ryu v1.0.16
felix>    Compiling idna v0.5.0
felix>    Compiling unsafe-libyaml v0.2.10
felix>    Compiling constant_time_eq v0.1.5
felix>    Compiling memchr v2.7.1
felix>    Compiling pin-utils v0.1.0
felix>    Compiling signal-hook-registry v1.4.1
felix>    Compiling crypto-common v0.1.6
felix>    Compiling block-buffer v0.10.4
felix>    Compiling digest v0.10.7
felix>    Compiling inout v0.1.3
felix>    Compiling mio v0.8.10
felix>    Compiling cipher v0.4.4
felix>    Compiling time v0.3.33
felix>    Compiling hmac v0.12.1
felix>    Compiling sha2 v0.10.8
felix>    Compiling sha1 v0.10.6
felix>    Compiling aes v0.8.3
felix>    Compiling url v2.5.0
felix>    Compiling parking_lot v0.12.1
felix>    Compiling pbkdf2 v0.11.0
felix>    Compiling signal-hook-mio v0.2.3
felix>    Compiling indexmap v2.2.2
felix> error[E0282]: type annotations needed for `Box<_>`
felix>   --> /build/felix-2.13.0-vendor.tar.gz/time/src/format_description/parse/mod.rs:83:9
felix>    |
felix> 83 |     let items = format_items
felix>    |         ^^^^^
felix> ...
felix> 86 |     Ok(items.into())
felix>    |              ---- type must be known at this point
felix>    |
felix> help: consider giving `items` an explicit type, where the placeholders `_` are specified
felix>    |
felix> 83 |     let items: Box<_> = format_items
felix>    |              ++++++++
felix>
felix>    Compiling dirs-sys v0.4.1
felix>    Compiling zstd-sys v2.0.9+zstd.1.5.5
felix>    Compiling libz-sys v1.1.15
felix>    Compiling bzip2-sys v0.1.11+1.0.8
felix>    Compiling libgit2-sys v0.16.1+1.7.1
felix> For more information about this error, try `rustc --explain E0282`.
felix> error: could not compile `time` (lib) due to 1 previous error
felix> warning: build failed, waiting for other jobs to finish...
error: builder for '/nix/store/wimrxbddkvxgwxhziazgw6kz06cx85r1-felix-2.13.0.drv' failed with exit code 101;
       last 10 log lines:
       >    |              ++++++++
       >
       >    Compiling dirs-sys v0.4.1
       >    Compiling zstd-sys v2.0.9+zstd.1.5.5
       >    Compiling libz-sys v1.1.15
       >    Compiling bzip2-sys v0.1.11+1.0.8
       >    Compiling libgit2-sys v0.16.1+1.7.1
       > For more information about this error, try `rustc --explain E0282`.
       > error: could not compile `time` (lib) due to 1 previous error
       > warning: build failed, waiting for other jobs to finish...
       For full logs, run 'nix log /nix/store/wimrxbddkvxgwxhziazgw6kz06cx85r1-felix-2.13.0.drv'.
error: 1 dependencies of derivation '/nix/store/1xlim010q9pxy85ns0x6k450iarypqm5-review-shell.drv' failed to build
┏━ 1 Errors:
┃ error: builder for '/nix/store/wimrxbddkvxgwxhziazgw6kz06cx85r1-felix-2.13.0.drv' failed with exit code 101;
┃        last 10 log lines:
┃        >    |              ++++++++
┃        >
┃        >    Compiling dirs-sys v0.4.1
┃        >    Compiling zstd-sys v2.0.9+zstd.1.5.5
┃        >    Compiling libz-sys v1.1.15
┃        >    Compiling bzip2-sys v0.1.11+1.0.8
┃        >    Compiling libgit2-sys v0.16.1+1.7.1
┃        > For more information about this error, try `rustc --explain E0282`.
┃        > error: could not compile `time` (lib) due to 1 previous error
┃        > warning: build failed, waiting for other jobs to finish...
┃        For full logs, run 'nix log /nix/store/wimrxbddkvxgwxhziazgw6kz06cx85r1-felix-2.13.0.drv'.
┣━ Dependency Graph:
┃ ┌─ ⚠ felix-2.13.0 failed with exit code 101 after ⏱ 7s in buildPhase
┃ ⏸ review-shell
┣━━━ Builds
┗━ ∑ ⏵ 0 │ ✔ 0 │ ⏸ 1 │ ⚠ Exited after 1 build failures at 17:02:42 after 8s

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/341840

1 package failed to build:
felix-fm
```
