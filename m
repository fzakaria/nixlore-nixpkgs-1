From: "AwesomeQubic" <AwesomeQubic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] binwalk: add PATH wrapper
Date: Tue, 04 Mar 2025 18:56:15 +0000
Message-ID: <386768.c2698600253@nixpkgs.nixlore.dev>
In-Reply-To: <386768@nixpkgs.nixlore.dev>
References: <386768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386768#issuecomment-2698600253
X-GitHub-Login: AwesomeQubic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@felbinger can you send me your `src/extractors/common.rs` from nix store I wanna compare them

for your information here are my build logs command `NIXPKGS_ALLOW_UNFREE=1 nix build github:AwesomeQubic/nixpkgs/fix-binwalk#binwalk --impure --rebuild --verbose`:
```
Using versionCheckHook
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/sz17s3c58ci5r9p8js1q8rhyslc2l6ga-source
source root is source
Executing cargoSetupPostUnpackHook
Finished cargoSetupPostUnpackHook
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Executing cargoSetupPostPatchHook
Validating consistency between /build/source/Cargo.lock and /build/binwalk-3.1.0-vendor/Cargo.lock
Finished cargoSetupPostPatchHook
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Executing cargoBuildHook
cargoBuildHook flags: -j 8 --target x86_64-unknown-linux-gnu --offline --profile release
[1m[32m   Compiling[0m libc v0.2.158
[1m[32m   Compiling[0m pkg-config v0.3.30
[1m[32m   Compiling[0m proc-macro2 v1.0.86
[1m[32m   Compiling[0m shlex v1.3.0
[1m[32m   Compiling[0m unicode-ident v1.0.13
[1m[32m   Compiling[0m cfg-if v1.0.0
[1m[32m   Compiling[0m semver v1.0.23
[1m[32m   Compiling[0m byteorder v1.5.0
[1m[32m   Compiling[0m autocfg v1.3.0
[1m[32m   Compiling[0m simd-adler32 v0.3.7
[1m[32m   Compiling[0m cc v1.1.21
[1m[32m   Compiling[0m memchr v2.7.4
[1m[32m   Compiling[0m num-traits v0.2.19
[1m[32m   Compiling[0m adler2 v2.0.0
[1m[32m   Compiling[0m rustc_version v0.4.1
[1m[32m   Compiling[0m miniz_oxide v0.8.0
[1m[32m   Compiling[0m yeslogic-fontconfig-sys v6.0.0
[1m[32m   Compiling[0m crc32fast v1.4.2
[1m[32m   Compiling[0m utf8parse v0.2.2
[1m[32m   Compiling[0m pathfinder_simd v0.5.4
[1m[32m   Compiling[0m quote v1.0.37
[1m[32m   Compiling[0m adler v1.0.2
[1m[32m   Compiling[0m log v0.4.22
[1m[32m   Compiling[0m syn v2.0.77
[1m[32m   Compiling[0m getrandom v0.2.15
[1m[32m   Compiling[0m flate2 v1.0.34
[1m[32m   Compiling[0m miniz_oxide v0.7.4
[1m[32m   Compiling[0m aho-corasick v1.1.3
[1m[32m   Compiling[0m anstyle-parse v0.2.5
[1m[32m   Compiling[0m freetype-sys v0.20.1
[1m[32m   Compiling[0m fdeflate v0.3.4
[1m[32m   Compiling[0m libloading v0.8.5
[1m[32m   Compiling[0m color_quant v1.1.0
[1m[32m   Compiling[0m anstyle-query v1.1.1
[1m[32m   Compiling[0m colorchoice v1.0.2
[1m[32m   Compiling[0m anstyle v1.0.8
[1m[32m   Compiling[0m is_terminal_polyfill v1.70.1
[1m[32m   Compiling[0m option-ext v0.2.0
[1m[32m   Compiling[0m bitflags v1.3.2
[1m[32m   Compiling[0m regex-syntax v0.8.4
[1m[32m   Compiling[0m png v0.17.13
[1m[32m   Compiling[0m dirs-sys v0.4.1
[1m[32m   Compiling[0m anstream v0.6.15
[1m[32m   Compiling[0m dlib v0.5.2
[1m[32m   Compiling[0m bzip2-sys v0.1.11+1.0.8
[1m[32m   Compiling[0m lzma-sys v0.1.20
[1m[32m   Compiling[0m rand_core v0.6.4
[1m[32m   Compiling[0m weezl v0.1.8
[1m[32m   Compiling[0m bytemuck v1.18.0
[1m[32m   Compiling[0m same-file v1.0.6
[1m[32m   Compiling[0m font-kit v0.14.2
[1m[32m   Compiling[0m plotters-backend v0.3.7
[1m[32m   Compiling[0m jpeg-decoder v0.3.1
[1m[32m   Compiling[0m regex-automata v0.4.7
[1m[32m   Compiling[0m lazy_static v1.5.0
[1m[32m   Compiling[0m once_cell v1.19.0
[1m[32m   Compiling[0m serde v1.0.210
[1m[32m   Compiling[0m pathfinder_geometry v0.5.1
[1m[32m   Compiling[0m image v0.24.9
[1m[32m   Compiling[0m gif v0.12.0
[1m[32m   Compiling[0m walkdir v2.5.0
[1m[32m   Compiling[0m zerocopy-derive v0.7.35
[1m[32m   Compiling[0m serde_derive v1.0.210
[1m[32m   Compiling[0m regex v1.10.6
[1m[32m   Compiling[0m zerocopy v0.7.35
[1m[32m   Compiling[0m dirs v5.0.1
[1m[32m   Compiling[0m ppv-lite86 v0.2.20
[1m[32m   Compiling[0m crc32c v0.6.8
[1m[32m   Compiling[0m rand_chacha v0.3.1
[1m[32m   Compiling[0m serde_json v1.0.128
[1m[32m   Compiling[0m heck v0.5.0
[1m[32m   Compiling[0m bitflags v2.6.0
[1m[32m   Compiling[0m float-ord v0.3.2
[1m[32m   Compiling[0m iana-time-zone v0.1.61
[1m[32m   Compiling[0m strsim v0.11.1
[1m[32m   Compiling[0m clap_lex v0.7.2
[1m[32m   Compiling[0m crc32-v2 v0.0.4
[1m[32m   Compiling[0m clap_builder v4.5.18
[1m[32m   Compiling[0m chrono v0.4.38
[1m[32m   Compiling[0m clap_derive v4.5.18
[1m[32m   Compiling[0m rand v0.8.5
[1m[32m   Compiling[0m env_filter v0.1.2
[1m[32m   Compiling[0m plotters-bitmap v0.3.7
[1m[32m   Compiling[0m uuid-macro-internal v1.10.0
[1m[32m   Compiling[0m plotters-svg v0.3.7
[1m[32m   Compiling[0m num_cpus v1.16.0
[1m[32m   Compiling[0m ttf-parser v0.20.0
[1m[32m   Compiling[0m humantime v2.1.0
[1m[32m   Compiling[0m itoa v1.0.11
[1m[32m   Compiling[0m ryu v1.0.18
[1m[32m   Compiling[0m env_logger v0.11.5
[1m[32m   Compiling[0m threadpool v1.8.1
[1m[32m   Compiling[0m uuid v1.10.0
[1m[32m   Compiling[0m clap v4.5.18
[1m[32m   Compiling[0m xz2 v0.1.7
[1m[32m   Compiling[0m bzip2 v0.4.4
[1m[32m   Compiling[0m colored v2.1.0
[1m[32m   Compiling[0m termsize v0.1.9
[1m[32m   Compiling[0m entropy v0.4.2
[1m[32m   Compiling[0m base64 v0.22.1
[1m[32m   Compiling[0m plotters v0.3.7
[1m[32m   Compiling[0m xxhash-rust v0.8.12
[1m[32m   Compiling[0m binwalk v3.1.0 (/build/source)
[1m[32m    Finished[0m `release` profile [optimized] target(s) in 55.10s
Executing cargoInstallPostBuildHook
Finished cargoInstallPostBuildHook
Finished cargoBuildHook
buildPhase completed in 55 seconds
Running phase: checkPhase
@nix { "action": "setPhase", "phase": "checkPhase" }
Executing cargoCheckHook
cargoCheckHook flags: -j 8 --profile release --target x86_64-unknown-linux-gnu --offline -- --skip=binwalk::Binwalk --skip=binwalk::Binwalk::scan --skip=binwalk::Binwalk::analyze --skip=binwalk::Binwalk::extract
[1m[32m   Compiling[0m binwalk v3.1.0 (/build/source)
[1m[32m    Finished[0m `release` profile [optimized] target(s) in 2.07s
[1m[32m     Running[0m unittests src/lib.rs (target/x86_64-unknown-linux-gnu/release/deps/binwalk-14494b1e58fe5045)

running 0 tests

test result: ok. 0 passed; 0 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.00s

[1m[32m     Running[0m unittests src/main.rs (target/x86_64-unknown-linux-gnu/release/deps/binwalk-82b8b6358a54b0ff)

running 0 tests

test result: ok. 0 passed; 0 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.00s

[1m[32m   Doc-tests[0m binwalk

running 26 tests
test src/extractors.rs - extractors (line 83) ... ignored
test src/extractors.rs - extractors (line 29) - compile ... ok
test src/common.rs - common::is_offset_safe (line 131) ... ok
test src/common.rs - common::read_file (line 11) ... ok
test src/common.rs - common::crc32 (line 50) ... ok
test src/common.rs - common::get_cstring (line 102) ... ok
test src/common.rs - common::epoch_to_string (line 67) ... ok
test src/extractors/common.rs - extractors::common::Chroot::carve_file (line 258) ... ok
test src/extractors/common.rs - extractors::common::Chroot::append_to_file (line 429) ... ok
test src/extractors/common.rs - extractors::common::Chroot::chrooted_path (line 198) ... ok
test src/extractors/common.rs - extractors::common::Chroot::create_block_device (line 347) ... ok
test src/extractors/common.rs - extractors::common::Chroot::create_character_device (line 315) ... ok
test src/extractors/common.rs - extractors::common::Chroot::create_directory (line 482) ... ok
test src/extractors/common.rs - extractors::common::Chroot::create_fifo (line 379) ... ok
test src/signatures.rs - signatures (line 16) ... ignored
test src/signatures.rs - signatures (line 57) ... ignored
test src/extractors/common.rs - extractors::common::Chroot::create_file (line 216) ... ok
test src/lib.rs - (line 5) - compile ... ok
test src/extractors/common.rs - extractors::common::Chroot::create_socket (line 404) ... ok
test src/structures.rs - structures (line 41) - compile ... ok
test src/extractors/common.rs - extractors::common::Chroot::make_executable (line 513) ... ok
test src/extractors/common.rs - extractors::common::Chroot::create_symlink (line 574) ... ok
test src/extractors/common.rs - extractors::common::Chroot::new (line 92) ... ok
test src/extractors/common.rs - extractors::common::Chroot::safe_path_join (line 151) ... ok
test src/structures/common.rs - structures::common::size (line 136) ... ok
test src/structures/common.rs - structures::common::parse (line 34) ... ok

test result: ok. 23 passed; 0 failed; 3 ignored; 0 measured; 6 filtered out; finished in 1.41s

Finished cargoCheckHook
Running phase: installPhase
@nix { "action": "setPhase", "phase": "installPhase" }
Executing cargoInstallHook
Finished cargoInstallHook
Running phase: fixupPhase
@nix { "action": "setPhase", "phase": "fixupPhase" }
shrinking RPATHs of ELF executables and libraries in /nix/store/654bg6nwfdgpcl6wzcz33ngagx2ay491-binwalk-3.1.0
shrinking /nix/store/654bg6nwfdgpcl6wzcz33ngagx2ay491-binwalk-3.1.0/bin/.binwalk-wrapped
checking for references to /build/ in /nix/store/654bg6nwfdgpcl6wzcz33ngagx2ay491-binwalk-3.1.0...
patching script interpreter paths in /nix/store/654bg6nwfdgpcl6wzcz33ngagx2ay491-binwalk-3.1.0
stripping (with command strip and flags -S -p) in  /nix/store/654bg6nwfdgpcl6wzcz33ngagx2ay491-binwalk-3.1.0/bin
Running phase: installCheckPhase
@nix { "action": "setPhase", "phase": "installCheckPhase" }
Executing versionCheckPhase
Successfully managed to find version 3.1.0 in the output of the command /nix/store/654bg6nwfdgpcl6wzcz33ngagx2ay491-binwalk-3.1.0/bin/binwalk -V
binwalk 3.1.0
Finished versionCheckPhase
no Makefile or custom installCheckPhase, doing nothing
```
no wait something is wrong, your make executable fails while my is ok? same line?
