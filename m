From: "EpicEric" <EpicEric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rustPlatform.fetchCargoVendor doesn't support v1 lockfile format
Date: Wed, 13 May 2026 23:53:10 +0000
Message-ID: <392872.c4446106861@nixpkgs.nixlore.dev>
In-Reply-To: <392872@nixpkgs.nixlore.dev>
References: <392872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/392872#issuecomment-4446106861
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to be the same issue preventing `pyrefly` from being updated to version 1.0.0:

  Build logs
```
these 3 derivations will be built:
  /nix/store/5aac90dw47imz2hxkxymwwllz7r978f9-pyrefly-1.0.0-vendor-staging.drv
  /nix/store/w1apqjgscy04ivp5yvmjalhchv04042c-pyrefly-1.0.0-vendor.drv
  /nix/store/qq73330yfq3yjvmm8dbkdci9nn1aj6rx-pyrefly-1.0.0.drv
building '/nix/store/5aac90dw47imz2hxkxymwwllz7r978f9-pyrefly-1.0.0-vendor-staging.drv'...
Running phase: unpackPhase
unpacking source archive /nix/store/r4z7z1jmxnk2l6ascgpaz4mcl9j3xk6b-source
source root is source
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: buildPhase
Skipping local dependency: pyrefly
Skipping local dependency: pyrefly_build
Skipping local dependency: pyrefly_bundled
Skipping local dependency: pyrefly_config
Skipping local dependency: pyrefly_derive
Skipping local dependency: pyrefly_graph
Skipping local dependency: pyrefly_python
Skipping local dependency: pyrefly_types
Skipping local dependency: pyrefly_util
Skipping local dependency: pyrefly_wasm
Skipping local dependency: tsp_types
Fetching https://github.com/rust-lang/backtrace-rs#df979dcf80027eb047d7bb9e0874710c15009f31 -> git/df979dcf80027eb047d7bb9e0874710c15009f31
Fetching https://github.com/facebookexperimental/cxx.git#d98f6c434f8e6a018533c31a7a4cf7cdc7252210 -> git/d98f6c434f8e6a018533c31a7a4cf7cdc7252210
Fetching https://github.com/yaahc/displaydoc#7dc6e324b1788a6b7fb9f3a1953c512923a3e9f0 -> git/7dc6e324b1788a6b7fb9f3a1953c512923a3e9f0
Fetching https://github.com/astral-sh/lsp-types#3512a9f33eadc5402cfab1b8f7340824c8ca1439 -> git/3512a9f33eadc5402cfab1b8f7340824c8ca1439
Fetching https://github.com/jakoschiko/quickcheck#6ecdf5bb4b0132ce66670b4d46453aa022ea892c -> git/6ecdf5bb4b0132ce66670b4d46453aa022ea892c
Fetching https://github.com/astral-sh/ruff/#474b00568ad78f02ad8e19b8166cbeb6d69f8511 -> git/474b00568ad78f02ad8e19b8166cbeb6d69f8511
Fetching https://static.crates.io/crates/Inflector/0.11.4/download -> tarballs/Inflector-0.11.4.tar.gz
Fetching https://static.crates.io/crates/clap_derive/4.6.1/download -> tarballs/clap_derive-4.6.1.tar.gz
Fetching https://static.crates.io/crates/darling/0.23.0/download -> tarballs/darling-0.23.0.tar.gz
Fetching https://static.crates.io/crates/fastrand/2.4.1/download -> tarballs/fastrand-2.4.1.tar.gz
Fetching https://static.crates.io/crates/atomic/0.5.3/download -> tarballs/atomic-0.5.3.tar.gz
Fetching https://static.crates.io/crates/attribute-derive/0.10.3/download -> tarballs/attribute-derive-0.10.3.tar.gz
Fetching https://static.crates.io/crates/clap_lex/1.0.0/download -> tarballs/clap_lex-1.0.0.tar.gz
Fetching https://static.crates.io/crates/attribute-derive-macro/0.10.3/download -> tarballs/attribute-derive-macro-0.10.3.tar.gz
Fetching https://static.crates.io/crates/filetime/0.2.27/download -> tarballs/filetime-0.2.27.tar.gz
Fetching https://static.crates.io/crates/addr2line/0.25.1/download -> tarballs/addr2line-0.25.1.tar.gz
Fetching https://static.crates.io/crates/codespan-reporting/0.13.1/download -> tarballs/codespan-reporting-0.13.1.tar.gz
Fetching https://static.crates.io/crates/autocfg/1.1.0/download -> tarballs/autocfg-1.1.0.tar.gz
Fetching https://static.crates.io/crates/backtrace-on-stack-overflow/0.3.0/download -> tarballs/backtrace-on-stack-overflow-0.3.0.tar.gz
Fetching https://static.crates.io/crates/find-msvc-tools/0.1.9/download -> tarballs/find-msvc-tools-0.1.9.tar.gz
Fetching https://static.crates.io/crates/collection_literals/1.0.2/download -> tarballs/collection_literals-1.0.2.tar.gz
Fetching https://static.crates.io/crates/base64/0.22.1/download -> tarballs/base64-0.22.1.tar.gz
Fetching https://static.crates.io/crates/darling_core/0.23.0/download -> tarballs/darling_core-0.23.0.tar.gz
Fetching https://static.crates.io/crates/colorchoice/1.0.0/download -> tarballs/colorchoice-1.0.0.tar.gz
Fetching https://static.crates.io/crates/foldhash/0.1.5/download -> tarballs/foldhash-0.1.5.tar.gz
Fetching https://static.crates.io/crates/bitflags/1.3.2/download -> tarballs/bitflags-1.3.2.tar.gz
Fetching https://static.crates.io/crates/bitflags/2.11.1/download -> tarballs/bitflags-2.11.1.tar.gz
Fetching https://static.crates.io/crates/compact_str/0.8.0/download -> tarballs/compact_str-0.8.0.tar.gz
Fetching https://static.crates.io/crates/adler2/2.0.0/download -> tarballs/adler2-2.0.0.tar.gz
Fetching https://static.crates.io/crates/darling_macro/0.23.0/download -> tarballs/darling_macro-0.23.0.tar.gz
Fetching https://static.crates.io/crates/foldhash/0.2.0/download -> tarballs/foldhash-0.2.0.tar.gz
Fetching https://static.crates.io/crates/blake3/1.8.2/download -> tarballs/blake3-1.8.2.tar.gz
Fetching https://static.crates.io/crates/ahash/0.8.12/download -> tarballs/ahash-0.8.12.tar.gz
Fetching https://static.crates.io/crates/compact_str/0.9.0/download -> tarballs/compact_str-0.9.0.tar.gz
Fetching https://static.crates.io/crates/aho-corasick/1.1.4/download -> tarballs/aho-corasick-1.1.4.tar.gz
Fetching https://static.crates.io/crates/dashmap/5.5.3/download -> tarballs/dashmap-5.5.3.tar.gz
Fetching https://static.crates.io/crates/form_urlencoded/1.2.2/download -> tarballs/form_urlencoded-1.2.2.tar.gz
Fetching https://static.crates.io/crates/block-buffer/0.10.2/download -> tarballs/block-buffer-0.10.2.tar.gz
Fetching https://static.crates.io/crates/configparser/3.1.0/download -> tarballs/configparser-3.1.0.tar.gz
Fetching https://static.crates.io/crates/bstr/1.12.1/download -> tarballs/bstr-1.12.1.tar.gz
Fetching https://static.crates.io/crates/allocative/0.3.4/download -> tarballs/allocative-0.3.4.tar.gz
Fetching https://static.crates.io/crates/fs-err/2.11.0/download -> tarballs/fs-err-2.11.0.tar.gz
Fetching https://static.crates.io/crates/dashmap/6.1.0/download -> tarballs/dashmap-6.1.0.tar.gz
Fetching https://static.crates.io/crates/console/0.16.1/download -> tarballs/console-0.16.1.tar.gz
Fetching https://static.crates.io/crates/bumpalo/3.20.2/download -> tarballs/bumpalo-3.20.2.tar.gz
Fetching https://static.crates.io/crates/byteorder/1.5.0/download -> tarballs/byteorder-1.5.0.tar.gz
Fetching https://static.crates.io/crates/fsevent-sys/4.1.0/download -> tarballs/fsevent-sys-4.1.0.tar.gz
Fetching https://static.crates.io/crates/deranged/0.5.5/download -> tarballs/deranged-0.5.5.tar.gz
Fetching https://static.crates.io/crates/bytes/1.11.1/download -> tarballs/bytes-1.11.1.tar.gz
Fetching https://static.crates.io/crates/console_error_panic_hook/0.1.7/download -> tarballs/console_error_panic_hook-0.1.7.tar.gz
Fetching https://static.crates.io/crates/allocative_derive/0.3.3/download -> tarballs/allocative_derive-0.3.3.tar.gz
Fetching https://static.crates.io/crates/futures/0.1.31/download -> tarballs/futures-0.1.31.tar.gz
Fetching https://static.crates.io/crates/capnp/0.25.4/download -> tarballs/capnp-0.25.4.tar.gz
Fetching https://static.crates.io/crates/derivative/2.2.0/download -> tarballs/derivative-2.2.0.tar.gz
Fetching https://static.crates.io/crates/allocator-api2/0.2.21/download -> tarballs/allocator-api2-0.2.21.tar.gz
Fetching https://static.crates.io/crates/castaway/0.2.4/download -> tarballs/castaway-0.2.4.tar.gz
Fetching https://static.crates.io/crates/android_system_properties/0.1.5/download -> tarballs/android_system_properties-0.1.5.tar.gz
Fetching https://static.crates.io/crates/cc/1.2.61/download -> tarballs/cc-1.2.61.tar.gz
Fetching https://static.crates.io/crates/derive-where/1.5.0/download -> tarballs/derive-where-1.5.0.tar.gz
Fetching https://static.crates.io/crates/cfg-if/1.0.4/download -> tarballs/cfg-if-1.0.4.tar.gz
Fetching https://static.crates.io/crates/futures/0.3.32/download -> tarballs/futures-0.3.32.tar.gz
Fetching https://static.crates.io/crates/anstream/0.6.21/download -> tarballs/anstream-0.6.21.tar.gz
Fetching https://static.crates.io/crates/chacha20/0.10.0/download -> tarballs/chacha20-0.10.0.tar.gz
Fetching https://static.crates.io/crates/diff/0.1.13/download -> tarballs/diff-0.1.13.tar.gz
Fetching https://static.crates.io/crates/anstream/1.0.0/download -> tarballs/anstream-1.0.0.tar.gz
Fetching https://static.crates.io/crates/const-str/0.4.3/download -> tarballs/const-str-0.4.3.tar.gz
Fetching https://static.crates.io/crates/chrono/0.4.44/download -> tarballs/chrono-0.4.44.tar.gz
Fetching https://static.crates.io/crates/futures-channel/0.3.32/download -> tarballs/futures-channel-0.3.32.tar.gz
Fetching https://static.crates.io/crates/anstyle/1.0.14/download -> tarballs/anstyle-1.0.14.tar.gz
Fetching https://static.crates.io/crates/constant_time_eq/0.3.1/download -> tarballs/constant_time_eq-0.3.1.tar.gz
Fetching https://static.crates.io/crates/clap/4.6.1/download -> tarballs/clap-4.6.1.tar.gz
Fetching https://static.crates.io/crates/digest/0.10.7/download -> tarballs/digest-0.10.7.tar.gz
Fetching https://static.crates.io/crates/futures-core/0.3.32/download -> tarballs/futures-core-0.3.32.tar.gz
Fetching https://static.crates.io/crates/clap_builder/4.6.0/download -> tarballs/clap_builder-4.6.0.tar.gz
Fetching https://static.crates.io/crates/convert_case/0.11.0/download -> tarballs/convert_case-0.11.0.tar.gz
Fetching https://static.crates.io/crates/anstyle-parse/0.2.0/download -> tarballs/anstyle-parse-0.2.0.tar.gz
Fetching https://static.crates.io/crates/get-size2/0.7.4/download -> tarballs/get-size2-0.7.4.tar.gz
Fetching https://static.crates.io/crates/core-foundation-sys/0.8.7/download -> tarballs/core-foundation-sys-0.8.7.tar.gz
Fetching https://static.crates.io/crates/anstyle-parse/1.0.0/download -> tarballs/anstyle-parse-1.0.0.tar.gz
Fetching https://static.crates.io/crates/dupe/0.9.1/download -> tarballs/dupe-0.9.1.tar.gz
Fetching https://static.crates.io/crates/futures-executor/0.3.32/download -> tarballs/futures-executor-0.3.32.tar.gz
Fetching https://static.crates.io/crates/cpufeatures/0.2.17/download -> tarballs/cpufeatures-0.2.17.tar.gz
Fetching https://static.crates.io/crates/anstyle-query/1.0.0/download -> tarballs/anstyle-query-1.0.0.tar.gz
Fetching https://static.crates.io/crates/cpufeatures/0.3.0/download -> tarballs/cpufeatures-0.3.0.tar.gz
Fetching https://static.crates.io/crates/futures-io/0.3.32/download -> tarballs/futures-io-0.3.32.tar.gz
Fetching https://static.crates.io/crates/dupe_derive/0.9.1/download -> tarballs/dupe_derive-0.9.1.tar.gz
Fetching https://static.crates.io/crates/getopts/0.2.21/download -> tarballs/getopts-0.2.21.tar.gz
Fetching https://static.crates.io/crates/crossbeam-channel/0.5.15/download -> tarballs/crossbeam-channel-0.5.15.tar.gz
Fetching https://static.crates.io/crates/anstyle-wincon/3.0.7/download -> tarballs/anstyle-wincon-3.0.7.tar.gz
Fetching https://static.crates.io/crates/getrandom/0.2.17/download -> tarballs/getrandom-0.2.17.tar.gz
Fetching https://static.crates.io/crates/futures-macro/0.3.32/download -> tarballs/futures-macro-0.3.32.tar.gz
Fetching https://static.crates.io/crates/crossbeam-deque/0.8.6/download -> tarballs/crossbeam-deque-0.8.6.tar.gz
Fetching https://static.crates.io/crates/dyn-clone/1.0.20/download -> tarballs/dyn-clone-1.0.20.tar.gz
Fetching https://static.crates.io/crates/anyhow/1.0.102/download -> tarballs/anyhow-1.0.102.tar.gz
Fetching https://static.crates.io/crates/crossbeam-epoch/0.9.18/download -> tarballs/crossbeam-epoch-0.9.18.tar.gz
Fetching https://static.crates.io/crates/getrandom/0.3.4/download -> tarballs/getrandom-0.3.4.tar.gz
Fetching https://static.crates.io/crates/futures-sink/0.3.32/download -> tarballs/futures-sink-0.3.32.tar.gz
Fetching https://static.crates.io/crates/append-only-vec/0.1.8/download -> tarballs/append-only-vec-0.1.8.tar.gz
Fetching https://static.crates.io/crates/crossbeam-utils/0.8.21/download -> tarballs/crossbeam-utils-0.8.21.tar.gz
Fetching https://static.crates.io/crates/getrandom/0.4.1/download -> tarballs/getrandom-0.4.1.tar.gz
Fetching https://static.crates.io/crates/either/1.15.0/download -> tarballs/either-1.15.0.tar.gz
Fetching https://static.crates.io/crates/crypto-common/0.1.7/download -> tarballs/crypto-common-0.1.7.tar.gz
Fetching https://static.crates.io/crates/futures-task/0.3.32/download -> tarballs/futures-task-0.3.32.tar.gz
Fetching https://static.crates.io/crates/arc-swap/1.9.1/download -> tarballs/arc-swap-1.9.1.tar.gz
Fetching https://static.crates.io/crates/gimli/0.32.3/download -> tarballs/gimli-0.32.3.tar.gz
Fetching https://static.crates.io/crates/ctor/0.1.26/download -> tarballs/ctor-0.1.26.tar.gz
Fetching https://static.crates.io/crates/icu_normalizer_data/2.2.0/download -> tarballs/icu_normalizer_data-2.2.0.tar.gz
Fetching https://static.crates.io/crates/futures-util/0.3.32/download -> tarballs/futures-util-0.3.32.tar.gz
Fetching https://static.crates.io/crates/glob/0.3.3/download -> tarballs/glob-0.3.3.tar.gz
Fetching https://static.crates.io/crates/embedded-io/0.7.1/download -> tarballs/embedded-io-0.7.1.tar.gz
Fetching https://static.crates.io/crates/argfile/0.2.1/download -> tarballs/argfile-0.2.1.tar.gz
Fetching https://static.crates.io/crates/globset/0.4.18/download -> tarballs/globset-0.4.18.tar.gz
Fetching https://static.crates.io/crates/hashbrown/0.12.3/download -> tarballs/hashbrown-0.12.3.tar.gz
Fetching https://static.crates.io/crates/arrayref/0.3.9/download -> tarballs/arrayref-0.3.9.tar.gz
Fetching https://static.crates.io/crates/fuzzy-matcher/0.3.7/download -> tarballs/fuzzy-matcher-0.3.7.tar.gz
Fetching https://static.crates.io/crates/encode_unicode/1.0.0/download -> tarballs/encode_unicode-1.0.0.tar.gz
Fetching https://static.crates.io/crates/arrayvec/0.7.6/download -> tarballs/arrayvec-0.7.6.tar.gz
Fetching https://static.crates.io/crates/fxhash/0.2.1/download -> tarballs/fxhash-0.2.1.tar.gz
Fetching https://static.crates.io/crates/itoa/1.0.18/download -> tarballs/itoa-1.0.18.tar.gz
Fetching https://static.crates.io/crates/hashbrown/0.14.5/download -> tarballs/hashbrown-0.14.5.tar.gz
Fetching https://static.crates.io/crates/generic-array/0.14.7/download -> tarballs/generic-array-0.14.7.tar.gz
Fetching https://static.crates.io/crates/enum-iterator/2.3.0/download -> tarballs/enum-iterator-2.3.0.tar.gz
Fetching https://static.crates.io/crates/hashbrown/0.15.5/download -> tarballs/hashbrown-0.15.5.tar.gz
Fetching https://static.crates.io/crates/get-size-derive2/0.7.4/download -> tarballs/get-size-derive2-0.7.4.tar.gz
Fetching https://static.crates.io/crates/enum-iterator-derive/1.5.0/download -> tarballs/enum-iterator-derive-1.5.0.tar.gz
Fetching https://static.crates.io/crates/icu_properties/2.2.0/download -> tarballs/icu_properties-2.2.0.tar.gz
Fetching https://static.crates.io/crates/hashbrown/0.16.1/download -> tarballs/hashbrown-0.16.1.tar.gz
Fetching https://static.crates.io/crates/jobserver/0.1.34/download -> tarballs/jobserver-0.1.34.tar.gz
Fetching https://static.crates.io/crates/memchr/2.8.0/download -> tarballs/memchr-2.8.0.tar.gz
Fetching https://static.crates.io/crates/env_logger/0.8.4/download -> tarballs/env_logger-0.8.4.tar.gz
Fetching https://static.crates.io/crates/js-sys/0.3.95/download -> tarballs/js-sys-0.3.95.tar.gz
Fetching https://static.crates.io/crates/hashbrown/0.17.0/download -> tarballs/hashbrown-0.17.0.tar.gz
Fetching https://static.crates.io/crates/icu_properties_data/2.2.0/download -> tarballs/icu_properties_data-2.2.0.tar.gz
Fetching https://static.crates.io/crates/kqueue/1.1.1/download -> tarballs/kqueue-1.1.1.tar.gz
Fetching https://static.crates.io/crates/heck/0.5.0/download -> tarballs/heck-0.5.0.tar.gz
Fetching https://static.crates.io/crates/equivalent/1.0.2/download -> tarballs/equivalent-1.0.2.tar.gz
Fetching https://static.crates.io/crates/memmap2/0.9.10/download -> tarballs/memmap2-0.9.10.tar.gz
Fetching https://static.crates.io/crates/hex/0.4.3/download -> tarballs/hex-0.4.3.tar.gz
Fetching https://static.crates.io/crates/kqueue-sys/1.0.4/download -> tarballs/kqueue-sys-1.0.4.tar.gz
Fetching https://static.crates.io/crates/home/0.5.12/download -> tarballs/home-0.5.12.tar.gz
Fetching https://static.crates.io/crates/memoffset/0.6.5/download -> tarballs/memoffset-0.6.5.tar.gz
Fetching https://static.crates.io/crates/errno/0.3.14/download -> tarballs/errno-0.3.14.tar.gz
Fetching https://static.crates.io/crates/lazy_static/1.5.0/download -> tarballs/lazy_static-1.5.0.tar.gz
Fetching https://static.crates.io/crates/human_bytes/0.4.3/download -> tarballs/human_bytes-0.4.3.tar.gz
Fetching https://static.crates.io/crates/memory-stats/1.2.0/download -> tarballs/memory-stats-1.2.0.tar.gz
Fetching https://static.crates.io/crates/iana-time-zone/0.1.65/download -> tarballs/iana-time-zone-0.1.65.tar.gz
Fetching https://static.crates.io/crates/leb128fmt/0.1.0/download -> tarballs/leb128fmt-0.1.0.tar.gz
Fetching https://static.crates.io/crates/mimalloc/0.1.48/download -> tarballs/mimalloc-0.1.48.tar.gz
Fetching https://static.crates.io/crates/iana-time-zone-haiku/0.1.1/download -> tarballs/iana-time-zone-haiku-0.1.1.tar.gz
Fetching https://static.crates.io/crates/libc/0.2.183/download -> tarballs/libc-0.2.183.tar.gz
Fetching https://static.crates.io/crates/faster-hex/0.6.1/download -> tarballs/faster-hex-0.6.1.tar.gz
Fetching https://static.crates.io/crates/icu_collections/2.2.0/download -> tarballs/icu_collections-2.2.0.tar.gz
Fetching https://static.crates.io/crates/miniz_oxide/0.8.8/download -> tarballs/miniz_oxide-0.8.8.tar.gz
Fetching https://static.crates.io/crates/icu_locale_core/2.2.0/download -> tarballs/icu_locale_core-2.2.0.tar.gz
Fetching https://static.crates.io/crates/parking_lot_core/0.9.12/download -> tarballs/parking_lot_core-0.9.12.tar.gz
Fetching https://static.crates.io/crates/icu_normalizer/2.2.0/download -> tarballs/icu_normalizer-2.2.0.tar.gz
Fetching https://static.crates.io/crates/prost/0.11.9/download -> tarballs/prost-0.11.9.tar.gz
Fetching https://static.crates.io/crates/libmimalloc-sys/0.1.44/download -> tarballs/libmimalloc-sys-0.1.44.tar.gz
Fetching https://static.crates.io/crates/icu_provider/2.2.0/download -> tarballs/icu_provider-2.2.0.tar.gz
Fetching https://static.crates.io/crates/parse-display/0.8.2/download -> tarballs/parse-display-0.8.2.tar.gz
Fetching https://static.crates.io/crates/libredox/0.1.12/download -> tarballs/libredox-0.1.12.tar.gz
Fetching https://static.crates.io/crates/id-arena/2.3.0/download -> tarballs/id-arena-2.3.0.tar.gz
Fetching https://static.crates.io/crates/parse-display-derive/0.8.2/download -> tarballs/parse-display-derive-0.8.2.tar.gz
Fetching https://static.crates.io/crates/prost-derive/0.11.9/download -> tarballs/prost-derive-0.11.9.tar.gz
Fetching https://static.crates.io/crates/link-cplusplus/1.0.12/download -> tarballs/link-cplusplus-1.0.12.tar.gz
Fetching https://static.crates.io/crates/mio/1.2.0/download -> tarballs/mio-1.2.0.tar.gz
Fetching https://static.crates.io/crates/prost-types/0.11.9/download -> tarballs/prost-types-0.11.9.tar.gz
Fetching https://static.crates.io/crates/ident_case/1.0.1/download -> tarballs/ident_case-1.0.1.tar.gz
Fetching https://static.crates.io/crates/paste/1.0.15/download -> tarballs/paste-1.0.15.tar.gz
Fetching https://static.crates.io/crates/pulldown-cmark/0.13.3/download -> tarballs/pulldown-cmark-0.13.3.tar.gz
Fetching https://static.crates.io/crates/nix/0.23.1/download -> tarballs/nix-0.23.1.tar.gz
Fetching https://static.crates.io/crates/path-absolutize/3.1.1/download -> tarballs/path-absolutize-3.1.1.tar.gz
Fetching https://static.crates.io/crates/pulldown-cmark-escape/0.11.0/download -> tarballs/pulldown-cmark-escape-0.11.0.tar.gz
Fetching https://static.crates.io/crates/idna/1.1.0/download -> tarballs/idna-1.1.0.tar.gz
Fetching https://static.crates.io/crates/path-dedot/3.1.1/download -> tarballs/path-dedot-3.1.1.tar.gz
Fetching https://static.crates.io/crates/notify/8.2.0/download -> tarballs/notify-8.2.0.tar.gz
Fetching https://static.crates.io/crates/quote/1.0.45/download -> tarballs/quote-1.0.45.tar.gz
Fetching https://static.crates.io/crates/linux-raw-sys/0.4.15/download -> tarballs/linux-raw-sys-0.4.15.tar.gz
Fetching https://static.crates.io/crates/pathdiff/0.2.3/download -> tarballs/pathdiff-0.2.3.tar.gz
Fetching https://static.crates.io/crates/notify-types/2.0.0/download -> tarballs/notify-types-2.0.0.tar.gz
Fetching https://static.crates.io/crates/quote-use/0.8.4/download -> tarballs/quote-use-0.8.4.tar.gz
Fetching https://static.crates.io/crates/nu-ansi-term/0.50.3/download -> tarballs/nu-ansi-term-0.50.3.tar.gz
Fetching https://static.crates.io/crates/quote-use-macros/0.8.4/download -> tarballs/quote-use-macros-0.8.4.tar.gz
Fetching https://static.crates.io/crates/percent-encoding/2.3.2/download -> tarballs/percent-encoding-2.3.2.tar.gz
Fetching https://static.crates.io/crates/idna_adapter/1.2.1/download -> tarballs/idna_adapter-1.2.1.tar.gz
Fetching https://static.crates.io/crates/r-efi/5.2.0/download -> tarballs/r-efi-5.2.0.tar.gz
Fetching https://static.crates.io/crates/num-bigint/0.4.6/download -> tarballs/num-bigint-0.4.6.tar.gz
Fetching https://static.crates.io/crates/phf/0.11.3/download -> tarballs/phf-0.11.3.tar.gz
Fetching https://static.crates.io/crates/rand/0.8.5/download -> tarballs/rand-0.8.5.tar.gz
Fetching https://static.crates.io/crates/num-conv/0.2.0/download -> tarballs/num-conv-0.2.0.tar.gz
Fetching https://static.crates.io/crates/phf_codegen/0.11.3/download -> tarballs/phf_codegen-0.11.3.tar.gz
Fetching https://static.crates.io/crates/rand/0.9.4/download -> tarballs/rand-0.9.4.tar.gz
Fetching https://static.crates.io/crates/ignore/0.4.25/download -> tarballs/ignore-0.4.25.tar.gz
Fetching https://static.crates.io/crates/num-integer/0.1.46/download -> tarballs/num-integer-0.1.46.tar.gz
Fetching https://static.crates.io/crates/phf_generator/0.11.1/download -> tarballs/phf_generator-0.11.1.tar.gz
Fetching https://static.crates.io/crates/num-traits/0.2.19/download -> tarballs/num-traits-0.2.19.tar.gz
Fetching https://static.crates.io/crates/rand/0.10.1/download -> tarballs/rand-0.10.1.tar.gz
Fetching https://static.crates.io/crates/linux-raw-sys/0.12.1/download -> tarballs/linux-raw-sys-0.12.1.tar.gz
Fetching https://static.crates.io/crates/phf_shared/0.11.3/download -> tarballs/phf_shared-0.11.3.tar.gz
Fetching https://static.crates.io/crates/rand_chacha/0.3.1/download -> tarballs/rand_chacha-0.3.1.tar.gz
Fetching https://static.crates.io/crates/num_threads/0.1.3/download -> tarballs/num_threads-0.1.3.tar.gz
Fetching https://static.crates.io/crates/pin-project-lite/0.2.17/download -> tarballs/pin-project-lite-0.2.17.tar.gz
Fetching https://static.crates.io/crates/index_vec/0.1.4/download -> tarballs/index_vec-0.1.4.tar.gz
Fetching https://static.crates.io/crates/rand_chacha/0.9.0/download -> tarballs/rand_chacha-0.9.0.tar.gz
Fetching https://static.crates.io/crates/pkg-config/0.3.33/download -> tarballs/pkg-config-0.3.33.tar.gz
Fetching https://static.crates.io/crates/rand_core/0.6.4/download -> tarballs/rand_core-0.6.4.tar.gz
Fetching https://static.crates.io/crates/object/0.37.3/download -> tarballs/object-0.37.3.tar.gz
Fetching https://static.crates.io/crates/portable-atomic/1.13.1/download -> tarballs/portable-atomic-1.13.1.tar.gz
Fetching https://static.crates.io/crates/rand_core/0.9.5/download -> tarballs/rand_core-0.9.5.tar.gz
Fetching https://static.crates.io/crates/once_cell/1.21.4/download -> tarballs/once_cell-1.21.4.tar.gz
Fetching https://static.crates.io/crates/indexmap/1.9.2/download -> tarballs/indexmap-1.9.2.tar.gz
Fetching https://static.crates.io/crates/potential_utf/0.1.4/download -> tarballs/potential_utf-0.1.4.tar.gz
Fetching https://static.crates.io/crates/rand_core/0.10.1/download -> tarballs/rand_core-0.10.1.tar.gz
Fetching https://static.crates.io/crates/os_str_bytes/7.1.1/download -> tarballs/os_str_bytes-7.1.1.tar.gz
Fetching https://static.crates.io/crates/litemap/0.8.1/download -> tarballs/litemap-0.8.1.tar.gz
Fetching https://static.crates.io/crates/powerfmt/0.2.0/download -> tarballs/powerfmt-0.2.0.tar.gz
Fetching https://static.crates.io/crates/parking_lot/0.11.2/download -> tarballs/parking_lot-0.11.2.tar.gz
Fetching https://static.crates.io/crates/rayon/1.12.0/download -> tarballs/rayon-1.12.0.tar.gz
Fetching https://static.crates.io/crates/lock_api/0.4.14/download -> tarballs/lock_api-0.4.14.tar.gz
Fetching https://static.crates.io/crates/ppv-lite86/0.2.21/download -> tarballs/ppv-lite86-0.2.21.tar.gz
Fetching https://static.crates.io/crates/indexmap/2.14.0/download -> tarballs/indexmap-2.14.0.tar.gz
Fetching https://static.crates.io/crates/rayon-core/1.13.0/download -> tarballs/rayon-core-1.13.0.tar.gz
Fetching https://static.crates.io/crates/pretty_assertions/1.4.1/download -> tarballs/pretty_assertions-1.4.1.tar.gz
Fetching https://static.crates.io/crates/parking_lot/0.12.5/download -> tarballs/parking_lot-0.12.5.tar.gz
Fetching https://static.crates.io/crates/lock_free_hashtable/0.1.2/download -> tarballs/lock_free_hashtable-0.1.2.tar.gz
Fetching https://static.crates.io/crates/redox_syscall/0.2.10/download -> tarballs/redox_syscall-0.2.10.tar.gz
Fetching https://static.crates.io/crates/prettyplease/0.2.37/download -> tarballs/prettyplease-0.2.37.tar.gz
Fetching https://static.crates.io/crates/parking_lot_core/0.8.5/download -> tarballs/parking_lot_core-0.8.5.tar.gz
Fetching https://static.crates.io/crates/log/0.4.29/download -> tarballs/log-0.4.29.tar.gz
Fetching https://static.crates.io/crates/redox_syscall/0.5.6/download -> tarballs/redox_syscall-0.5.6.tar.gz
Fetching https://static.crates.io/crates/proc-macro-utils/0.10.0/download -> tarballs/proc-macro-utils-0.10.0.tar.gz
Fetching https://static.crates.io/crates/ref-cast/1.0.25/download -> tarballs/ref-cast-1.0.25.tar.gz
Fetching https://static.crates.io/crates/lsp-server/0.7.9/download -> tarballs/lsp-server-0.7.9.tar.gz
Fetching https://static.crates.io/crates/redox_syscall/0.7.0/download -> tarballs/redox_syscall-0.7.0.tar.gz
Fetching https://static.crates.io/crates/proc-macro2/1.0.106/download -> tarballs/proc-macro2-1.0.106.tar.gz
Fetching https://static.crates.io/crates/indicatif/0.18.4/download -> tarballs/indicatif-0.18.4.tar.gz
Fetching https://static.crates.io/crates/manyhow/0.11.4/download -> tarballs/manyhow-0.11.4.tar.gz
Fetching https://static.crates.io/crates/serde-wasm-bindgen/0.6.5/download -> tarballs/serde-wasm-bindgen-0.6.5.tar.gz
Fetching https://static.crates.io/crates/static_assertions/1.1.0/download -> tarballs/static_assertions-1.1.0.tar.gz
Fetching https://static.crates.io/crates/manyhow-macros/0.11.4/download -> tarballs/manyhow-macros-0.11.4.tar.gz
Fetching https://static.crates.io/crates/ref-cast-impl/1.0.25/download -> tarballs/ref-cast-impl-1.0.25.tar.gz
Fetching https://static.crates.io/crates/maplit/1.0.2/download -> tarballs/maplit-1.0.2.tar.gz
Fetching https://static.crates.io/crates/regex/1.12.3/download -> tarballs/regex-1.12.3.tar.gz
Fetching https://static.crates.io/crates/serde_bser/0.4.0/download -> tarballs/serde_bser-0.4.0.tar.gz
Fetching https://static.crates.io/crates/inotify/0.11.1/download -> tarballs/inotify-0.11.1.tar.gz
Fetching https://static.crates.io/crates/matchers/0.2.0/download -> tarballs/matchers-0.2.0.tar.gz
Fetching https://static.crates.io/crates/time-core/0.1.8/download -> tarballs/time-core-0.1.8.tar.gz
Fetching https://static.crates.io/crates/serde_bytes/0.11.19/download -> tarballs/serde_bytes-0.11.19.tar.gz
Fetching https://static.crates.io/crates/static_interner/0.1.1/download -> tarballs/static_interner-0.1.1.tar.gz
Fetching https://static.crates.io/crates/strsim/0.10.0/download -> tarballs/strsim-0.10.0.tar.gz
Fetching https://static.crates.io/crates/serde_core/1.0.228/download -> tarballs/serde_core-1.0.228.tar.gz
Fetching https://static.crates.io/crates/inotify-sys/0.1.5/download -> tarballs/inotify-sys-0.1.5.tar.gz
Fetching https://static.crates.io/crates/regex-automata/0.4.14/download -> tarballs/regex-automata-0.4.14.tar.gz
Fetching https://static.crates.io/crates/strsim/0.11.1/download -> tarballs/strsim-0.11.1.tar.gz
Fetching https://static.crates.io/crates/serde_derive/1.0.228/download -> tarballs/serde_derive-1.0.228.tar.gz
Fetching https://static.crates.io/crates/structmeta/0.2.0/download -> tarballs/structmeta-0.2.0.tar.gz
Fetching https://static.crates.io/crates/serde_json/1.0.149/download -> tarballs/serde_json-1.0.149.tar.gz
Fetching https://static.crates.io/crates/instant/0.1.12/download -> tarballs/instant-0.1.12.tar.gz
Fetching https://static.crates.io/crates/regex-syntax/0.7.5/download -> tarballs/regex-syntax-0.7.5.tar.gz
Fetching https://static.crates.io/crates/structmeta-derive/0.2.0/download -> tarballs/structmeta-derive-0.2.0.tar.gz
Fetching https://static.crates.io/crates/regex-syntax/0.8.10/download -> tarballs/regex-syntax-0.8.10.tar.gz
Fetching https://static.crates.io/crates/subtle/2.6.1/download -> tarballs/subtle-2.6.1.tar.gz
Fetching https://static.crates.io/crates/serde_jsonrc/0.1.0/download -> tarballs/serde_jsonrc-0.1.0.tar.gz
Fetching https://static.crates.io/crates/interpolator/0.5.0/download -> tarballs/interpolator-0.5.0.tar.gz
Fetching https://static.crates.io/crates/syn/1.0.109/download -> tarballs/syn-1.0.109.tar.gz
Fetching https://static.crates.io/crates/relative-path/1.9.3/download -> tarballs/relative-path-1.9.3.tar.gz
Fetching https://static.crates.io/crates/serde_repr/0.1.20/download -> tarballs/serde_repr-0.1.20.tar.gz
Fetching https://static.crates.io/crates/serde_spanned/1.1.1/download -> tarballs/serde_spanned-1.1.1.tar.gz
Fetching https://static.crates.io/crates/rustc-demangle/0.1.27/download -> tarballs/rustc-demangle-0.1.27.tar.gz
Fetching https://static.crates.io/crates/is-macro/0.3.6/download -> tarballs/is-macro-0.3.6.tar.gz
Fetching https://static.crates.io/crates/serde_with/3.18.0/download -> tarballs/serde_with-3.18.0.tar.gz
Fetching https://static.crates.io/crates/rustc-hash/2.1.2/download -> tarballs/rustc-hash-2.1.2.tar.gz
Fetching https://static.crates.io/crates/syn/2.0.117/download -> tarballs/syn-2.0.117.tar.gz
Fetching https://static.crates.io/crates/is_terminal_polyfill/1.70.1/download -> tarballs/is_terminal_polyfill-1.70.1.tar.gz
Fetching https://static.crates.io/crates/serde_with_macros/3.18.0/download -> tarballs/serde_with_macros-3.18.0.tar.gz
Fetching https://static.crates.io/crates/rustix/0.38.44/download -> tarballs/rustix-0.38.44.tar.gz
Fetching https://static.crates.io/crates/sha2/0.10.9/download -> tarballs/sha2-0.10.9.tar.gz
Fetching https://static.crates.io/crates/synstructure/0.13.2/download -> tarballs/synstructure-0.13.2.tar.gz
Fetching https://static.crates.io/crates/rustix/1.1.4/download -> tarballs/rustix-1.1.4.tar.gz
Fetching https://static.crates.io/crates/sharded-slab/0.1.4/download -> tarballs/sharded-slab-0.1.4.tar.gz
Fetching https://static.crates.io/crates/itertools/0.10.5/download -> tarballs/itertools-0.10.5.tar.gz
Fetching https://static.crates.io/crates/shlex/1.3.0/download -> tarballs/shlex-1.3.0.tar.gz
Fetching https://static.crates.io/crates/unicode-ident/1.0.24/download -> tarballs/unicode-ident-1.0.24.tar.gz
Fetching https://static.crates.io/crates/signal-hook-registry/1.4.5/download -> tarballs/signal-hook-registry-1.4.5.tar.gz
Fetching https://static.crates.io/crates/siphasher/1.0.1/download -> tarballs/siphasher-1.0.1.tar.gz
Fetching https://static.crates.io/crates/slab/0.4.12/download -> tarballs/slab-0.4.12.tar.gz
Fetching https://static.crates.io/crates/tar/0.4.45/download -> tarballs/tar-0.4.45.tar.gz
Fetching https://static.crates.io/crates/smallvec/1.15.1/download -> tarballs/smallvec-1.15.1.tar.gz
Fetching https://static.crates.io/crates/socket2/0.6.3/download -> tarballs/socket2-0.6.3.tar.gz
Fetching https://static.crates.io/crates/sorted_vector_map/0.2.1/download -> tarballs/sorted_vector_map-0.2.1.tar.gz
Fetching https://static.crates.io/crates/itertools/0.14.0/download -> tarballs/itertools-0.14.0.tar.gz
Fetching https://static.crates.io/crates/tempfile/3.27.0/download -> tarballs/tempfile-3.27.0.tar.gz
Fetching https://static.crates.io/crates/stable_deref_trait/1.2.0/download -> tarballs/stable_deref_trait-1.2.0.tar.gz
Fetching https://static.crates.io/crates/unicode-normalization/0.1.25/download -> tarballs/unicode-normalization-0.1.25.tar.gz
Fetching https://static.crates.io/crates/starlark_map/0.13.0/download -> tarballs/starlark_map-0.13.0.tar.gz
Fetching https://static.crates.io/crates/termcolor/1.4.1/download -> tarballs/termcolor-1.4.1.tar.gz
Fetching https://static.crates.io/crates/wasm-bindgen-macro/0.2.118/download -> tarballs/wasm-bindgen-macro-0.2.118.tar.gz
Fetching https://static.crates.io/crates/unicode-segmentation/1.13.2/download -> tarballs/unicode-segmentation-1.13.2.tar.gz
Fetching https://static.crates.io/crates/terminal_size/0.4.4/download -> tarballs/terminal_size-0.4.4.tar.gz
Fetching https://static.crates.io/crates/unicode-width/0.1.14/download -> tarballs/unicode-width-0.1.14.tar.gz
Fetching https://static.crates.io/crates/itoa/0.4.8/download -> tarballs/itoa-0.4.8.tar.gz
Fetching https://static.crates.io/crates/thiserror/1.0.69/download -> tarballs/thiserror-1.0.69.tar.gz
Fetching https://static.crates.io/crates/wasm-bindgen-macro-support/0.2.118/download -> tarballs/wasm-bindgen-macro-support-0.2.118.tar.gz
Fetching https://static.crates.io/crates/unicode-width/0.2.2/download -> tarballs/unicode-width-0.2.2.tar.gz
Fetching https://static.crates.io/crates/thiserror/2.0.18/download -> tarballs/thiserror-2.0.18.tar.gz
Fetching https://static.crates.io/crates/wasm-bindgen-shared/0.2.118/download -> tarballs/wasm-bindgen-shared-0.2.118.tar.gz
Fetching https://static.crates.io/crates/windows-sys/0.60.2/download -> tarballs/windows-sys-0.60.2.tar.gz
Fetching https://static.crates.io/crates/wasm-encoder/0.244.0/download -> tarballs/wasm-encoder-0.244.0.tar.gz
Fetching https://static.crates.io/crates/unicode-xid/0.2.6/download -> tarballs/unicode-xid-0.2.6.tar.gz
Fetching https://static.crates.io/crates/thiserror-impl/1.0.69/download -> tarballs/thiserror-impl-1.0.69.tar.gz
Fetching https://static.crates.io/crates/wasm-metadata/0.244.0/download -> tarballs/wasm-metadata-0.244.0.tar.gz
Fetching https://static.crates.io/crates/thiserror-impl/2.0.18/download -> tarballs/thiserror-impl-2.0.18.tar.gz
Fetching https://static.crates.io/crates/wasmparser/0.244.0/download -> tarballs/wasmparser-0.244.0.tar.gz
Fetching https://static.crates.io/crates/watchman_client/0.9.0/download -> tarballs/watchman_client-0.9.0.tar.gz
Fetching https://static.crates.io/crates/web-time/1.1.0/download -> tarballs/web-time-1.1.0.tar.gz
Fetching https://static.crates.io/crates/which/4.4.2/download -> tarballs/which-4.4.2.tar.gz
Fetching https://static.crates.io/crates/unicode_names2/1.2.2/download -> tarballs/unicode_names2-1.2.2.tar.gz
Fetching https://static.crates.io/crates/thread_local/1.1.9/download -> tarballs/thread_local-1.1.9.tar.gz
Fetching https://static.crates.io/crates/winapi/0.3.9/download -> tarballs/winapi-0.3.9.tar.gz
Fetching https://static.crates.io/crates/tikv-jemalloc-sys/0.6.1+5.3.0-1-ge13ca993e8ccb9ba9847cc330696e02839f328f7/download -> tarballs/tikv-jemalloc-sys-0.6.1+5.3.0-1-ge13ca993e8ccb9ba9847cc330696e02839f328f7.tar.gz
Fetching https://static.crates.io/crates/unicode_names2_generator/1.2.2/download -> tarballs/unicode_names2_generator-1.2.2.tar.gz
Fetching https://static.crates.io/crates/winapi-i686-pc-windows-gnu/0.4.0/download -> tarballs/winapi-i686-pc-windows-gnu-0.4.0.tar.gz
Fetching https://static.crates.io/crates/windows-sys/0.61.2/download -> tarballs/windows-sys-0.61.2.tar.gz
Fetching https://static.crates.io/crates/winapi-util/0.1.11/download -> tarballs/winapi-util-0.1.11.tar.gz
Fetching https://static.crates.io/crates/unit-prefix/0.5.1/download -> tarballs/unit-prefix-0.5.1.tar.gz
Fetching https://static.crates.io/crates/winapi-x86_64-pc-windows-gnu/0.4.0/download -> tarballs/winapi-x86_64-pc-windows-gnu-0.4.0.tar.gz
Fetching https://static.crates.io/crates/url/2.5.8/download -> tarballs/url-2.5.8.tar.gz
Fetching https://static.crates.io/crates/tikv-jemallocator/0.6.1/download -> tarballs/tikv-jemallocator-0.6.1.tar.gz
Fetching https://static.crates.io/crates/time/0.3.47/download -> tarballs/time-0.3.47.tar.gz
Fetching https://static.crates.io/crates/utf8_iter/1.0.4/download -> tarballs/utf8_iter-1.0.4.tar.gz
Fetching https://static.crates.io/crates/windows_x86_64_gnullvm/0.48.5/download -> tarballs/windows_x86_64_gnullvm-0.48.5.tar.gz
Fetching https://static.crates.io/crates/utf8parse/0.2.2/download -> tarballs/utf8parse-0.2.2.tar.gz
Fetching https://static.crates.io/crates/windows-targets/0.48.5/download -> tarballs/windows-targets-0.48.5.tar.gz
Fetching https://static.crates.io/crates/windows-targets/0.52.6/download -> tarballs/windows-targets-0.52.6.tar.gz
Fetching https://static.crates.io/crates/uuid/1.23.1/download -> tarballs/uuid-1.23.1.tar.gz
Fetching https://static.crates.io/crates/windows-targets/0.53.2/download -> tarballs/windows-targets-0.53.2.tar.gz
Fetching https://static.crates.io/crates/windows_aarch64_gnullvm/0.48.5/download -> tarballs/windows_aarch64_gnullvm-0.48.5.tar.gz
Fetching https://static.crates.io/crates/uuid-rng-internal/1.23.1/download -> tarballs/uuid-rng-internal-1.23.1.tar.gz
Fetching https://static.crates.io/crates/windows_x86_64_gnullvm/0.52.6/download -> tarballs/windows_x86_64_gnullvm-0.52.6.tar.gz
Fetching https://static.crates.io/crates/windows_aarch64_gnullvm/0.52.6/download -> tarballs/windows_aarch64_gnullvm-0.52.6.tar.gz
Fetching https://static.crates.io/crates/valuable/0.1.1/download -> tarballs/valuable-0.1.1.tar.gz
Fetching https://static.crates.io/crates/windows_x86_64_gnullvm/0.53.0/download -> tarballs/windows_x86_64_gnullvm-0.53.0.tar.gz
Fetching https://static.crates.io/crates/windows-core/0.62.2/download -> tarballs/windows-core-0.62.2.tar.gz
Fetching https://static.crates.io/crates/windows_aarch64_gnullvm/0.53.0/download -> tarballs/windows_aarch64_gnullvm-0.53.0.tar.gz
Fetching https://static.crates.io/crates/vec1/1.12.1/download -> tarballs/vec1-1.12.1.tar.gz
Fetching https://static.crates.io/crates/windows_x86_64_msvc/0.48.5/download -> tarballs/windows_x86_64_msvc-0.48.5.tar.gz
Fetching https://static.crates.io/crates/windows-implement/0.60.2/download -> tarballs/windows-implement-0.60.2.tar.gz
Fetching https://static.crates.io/crates/windows-interface/0.59.3/download -> tarballs/windows-interface-0.59.3.tar.gz
Fetching https://static.crates.io/crates/windows_x86_64_msvc/0.52.6/download -> tarballs/windows_x86_64_msvc-0.52.6.tar.gz
Fetching https://static.crates.io/crates/windows_aarch64_msvc/0.48.5/download -> tarballs/windows_aarch64_msvc-0.48.5.tar.gz
Fetching https://static.crates.io/crates/version_check/0.9.5/download -> tarballs/version_check-0.9.5.tar.gz
Fetching https://static.crates.io/crates/windows-link/0.2.1/download -> tarballs/windows-link-0.2.1.tar.gz
Fetching https://static.crates.io/crates/windows_x86_64_msvc/0.53.0/download -> tarballs/windows_x86_64_msvc-0.53.0.tar.gz
Fetching https://static.crates.io/crates/windows_aarch64_msvc/0.52.6/download -> tarballs/windows_aarch64_msvc-0.52.6.tar.gz
Fetching https://static.crates.io/crates/walkdir/2.5.0/download -> tarballs/walkdir-2.5.0.tar.gz
Fetching https://static.crates.io/crates/winnow/0.7.15/download -> tarballs/winnow-0.7.15.tar.gz
Fetching https://static.crates.io/crates/windows-result/0.4.1/download -> tarballs/windows-result-0.4.1.tar.gz
Fetching https://static.crates.io/crates/winnow/1.0.1/download -> tarballs/winnow-1.0.1.tar.gz
Fetching https://static.crates.io/crates/windows_aarch64_msvc/0.53.0/download -> tarballs/windows_aarch64_msvc-0.53.0.tar.gz
Fetching https://static.crates.io/crates/wit-bindgen/0.46.0/download -> tarballs/wit-bindgen-0.46.0.tar.gz
Fetching https://static.crates.io/crates/wit-bindgen/0.51.0/download -> tarballs/wit-bindgen-0.51.0.tar.gz
Fetching https://static.crates.io/crates/windows_i686_gnu/0.48.5/download -> tarballs/windows_i686_gnu-0.48.5.tar.gz
Fetching https://static.crates.io/crates/wasi/0.11.0+wasi-snapshot-preview1/download -> tarballs/wasi-0.11.0+wasi-snapshot-preview1.tar.gz
Fetching https://static.crates.io/crates/wit-bindgen-core/0.51.0/download -> tarballs/wit-bindgen-core-0.51.0.tar.gz
Fetching https://static.crates.io/crates/wit-bindgen-rust/0.51.0/download -> tarballs/wit-bindgen-rust-0.51.0.tar.gz
Fetching https://static.crates.io/crates/windows-strings/0.5.1/download -> tarballs/windows-strings-0.5.1.tar.gz
Fetching https://static.crates.io/crates/windows_i686_gnu/0.52.6/download -> tarballs/windows_i686_gnu-0.52.6.tar.gz
Fetching https://static.crates.io/crates/wit-bindgen-rust-macro/0.51.0/download -> tarballs/wit-bindgen-rust-macro-0.51.0.tar.gz
Fetching https://static.crates.io/crates/windows-sys/0.48.0/download -> tarballs/windows-sys-0.48.0.tar.gz
Fetching https://static.crates.io/crates/wasip2/1.0.1+wasi-0.2.4/download -> tarballs/wasip2-1.0.1+wasi-0.2.4.tar.gz
Fetching https://static.crates.io/crates/windows_i686_gnu/0.53.0/download -> tarballs/windows_i686_gnu-0.53.0.tar.gz
Fetching https://static.crates.io/crates/wit-component/0.244.0/download -> tarballs/wit-component-0.244.0.tar.gz
Fetching https://static.crates.io/crates/windows-sys/0.52.0/download -> tarballs/windows-sys-0.52.0.tar.gz
Fetching https://static.crates.io/crates/wasip3/0.4.0+wasi-0.3.0-rc-2026-01-06/download -> tarballs/wasip3-0.4.0+wasi-0.3.0-rc-2026-01-06.tar.gz
Fetching https://static.crates.io/crates/wit-parser/0.244.0/download -> tarballs/wit-parser-0.244.0.tar.gz
Fetching https://static.crates.io/crates/windows_i686_gnullvm/0.52.6/download -> tarballs/windows_i686_gnullvm-0.52.6.tar.gz
Fetching https://static.crates.io/crates/writeable/0.6.2/download -> tarballs/writeable-0.6.2.tar.gz
Fetching https://static.crates.io/crates/windows_i686_gnullvm/0.53.0/download -> tarballs/windows_i686_gnullvm-0.53.0.tar.gz
Fetching https://static.crates.io/crates/xattr/1.6.1/download -> tarballs/xattr-1.6.1.tar.gz
Fetching https://static.crates.io/crates/windows-sys/0.59.0/download -> tarballs/windows-sys-0.59.0.tar.gz
Fetching https://static.crates.io/crates/wasm-bindgen/0.2.118/download -> tarballs/wasm-bindgen-0.2.118.tar.gz
Fetching https://static.crates.io/crates/xxhash-rust/0.8.15/download -> tarballs/xxhash-rust-0.8.15.tar.gz
Fetching https://static.crates.io/crates/windows_i686_msvc/0.48.5/download -> tarballs/windows_i686_msvc-0.48.5.tar.gz
Fetching https://static.crates.io/crates/yansi/1.0.1/download -> tarballs/yansi-1.0.1.tar.gz
Fetching https://static.crates.io/crates/zerocopy-derive/0.8.48/download -> tarballs/zerocopy-derive-0.8.48.tar.gz
Fetching https://static.crates.io/crates/yoke/0.8.2/download -> tarballs/yoke-0.8.2.tar.gz
Fetching https://static.crates.io/crates/windows_i686_msvc/0.52.6/download -> tarballs/windows_i686_msvc-0.52.6.tar.gz
Fetching https://static.crates.io/crates/yoke-derive/0.8.2/download -> tarballs/yoke-derive-0.8.2.tar.gz
Fetching https://static.crates.io/crates/zerocopy/0.8.48/download -> tarballs/zerocopy-0.8.48.tar.gz
Fetching https://static.crates.io/crates/windows_i686_msvc/0.53.0/download -> tarballs/windows_i686_msvc-0.53.0.tar.gz
Fetching https://static.crates.io/crates/windows_x86_64_gnu/0.48.5/download -> tarballs/windows_x86_64_gnu-0.48.5.tar.gz
Fetching https://static.crates.io/crates/windows_x86_64_gnu/0.52.6/download -> tarballs/windows_x86_64_gnu-0.52.6.tar.gz
Fetching https://static.crates.io/crates/zerofrom/0.1.7/download -> tarballs/zerofrom-0.1.7.tar.gz
Fetching https://static.crates.io/crates/windows_x86_64_gnu/0.53.0/download -> tarballs/windows_x86_64_gnu-0.53.0.tar.gz
Fetching https://static.crates.io/crates/zerofrom-derive/0.1.7/download -> tarballs/zerofrom-derive-0.1.7.tar.gz
Fetching https://static.crates.io/crates/zerotrie/0.2.4/download -> tarballs/zerotrie-0.2.4.tar.gz
Fetching https://static.crates.io/crates/zerovec/0.11.6/download -> tarballs/zerovec-0.11.6.tar.gz
Fetching https://static.crates.io/crates/zerovec-derive/0.11.3/download -> tarballs/zerovec-derive-0.11.3.tar.gz
Fetching https://static.crates.io/crates/zmij/1.0.21/download -> tarballs/zmij-1.0.21.tar.gz
Fetching https://static.crates.io/crates/zstd/0.13.3/download -> tarballs/zstd-0.13.3.tar.gz
Fetching https://static.crates.io/crates/zstd-safe/7.2.4/download -> tarballs/zstd-safe-7.2.4.tar.gz
Fetching https://static.crates.io/crates/zstd-sys/2.0.16+zstd.1.5.7/download -> tarballs/zstd-sys-2.0.16+zstd.1.5.7.tar.gz
Fetching https://static.crates.io/crates/time-macros/0.2.27/download -> tarballs/time-macros-0.2.27.tar.gz
Fetching https://static.crates.io/crates/tinystr/0.8.3/download -> tarballs/tinystr-0.8.3.tar.gz
Fetching https://static.crates.io/crates/tinyvec/1.11.0/download -> tarballs/tinyvec-1.11.0.tar.gz
Fetching https://static.crates.io/crates/tinyvec_macros/0.1.0/download -> tarballs/tinyvec_macros-0.1.0.tar.gz
Fetching https://static.crates.io/crates/tokio/1.52.1/download -> tarballs/tokio-1.52.1.tar.gz
Fetching https://static.crates.io/crates/tokio-macros/2.7.0/download -> tarballs/tokio-macros-2.7.0.tar.gz
Fetching https://static.crates.io/crates/tokio-util/0.6.10/download -> tarballs/tokio-util-0.6.10.tar.gz
Fetching https://static.crates.io/crates/toml/0.9.12+spec-1.1.0/download -> tarballs/toml-0.9.12+spec-1.1.0.tar.gz
Fetching https://static.crates.io/crates/toml_datetime/0.7.5+spec-1.1.0/download -> tarballs/toml_datetime-0.7.5+spec-1.1.0.tar.gz
Fetching https://static.crates.io/crates/toml_edit/0.23.10+spec-1.0.0/download -> tarballs/toml_edit-0.23.10+spec-1.0.0.tar.gz
Fetching https://static.crates.io/crates/toml_parser/1.1.2+spec-1.1.0/download -> tarballs/toml_parser-1.1.2+spec-1.1.0.tar.gz
Fetching https://static.crates.io/crates/toml_writer/1.1.1+spec-1.1.0/download -> tarballs/toml_writer-1.1.1+spec-1.1.0.tar.gz
Fetching https://static.crates.io/crates/tracing/0.1.44/download -> tarballs/tracing-0.1.44.tar.gz
Fetching https://static.crates.io/crates/tracing-attributes/0.1.31/download -> tarballs/tracing-attributes-0.1.31.tar.gz
Fetching https://static.crates.io/crates/tracing-core/0.1.36/download -> tarballs/tracing-core-0.1.36.tar.gz
Fetching https://static.crates.io/crates/tracing-log/0.2.0/download -> tarballs/tracing-log-0.2.0.tar.gz
Fetching https://static.crates.io/crates/tracing-serde/0.2.0/download -> tarballs/tracing-serde-0.2.0.tar.gz
Fetching https://static.crates.io/crates/tracing-subscriber/0.3.23/download -> tarballs/tracing-subscriber-0.3.23.tar.gz
Fetching https://static.crates.io/crates/triomphe/0.1.15/download -> tarballs/triomphe-0.1.15.tar.gz
Fetching https://static.crates.io/crates/typenum/1.19.0/download -> tarballs/typenum-1.19.0.tar.gz
Fetching https://static.crates.io/crates/unicase/2.9.0/download -> tarballs/unicase-2.9.0.tar.gz
multiprocessing.pool.RemoteTraceback:
"""
Traceback (most recent call last):
  File "/nix/store/kj7rkf8biblrkijayvj7kw0gxz9cz6hp-python3-3.13.12-env/lib/python3.13/multiprocessing/pool.py", line 125, in worker
    result = (True, func(*args, **kwds))
                    ~~~~^^^^^^^^^^^^^^^
  File "/nix/store/kj7rkf8biblrkijayvj7kw0gxz9cz6hp-python3-3.13.12-env/lib/python3.13/multiprocessing/pool.py", line 51, in starmapstar
    return list(itertools.starmap(args[0], args[1]))
  File "/nix/store/16qir5ypw51gsc66zg6hg7rns07qf3n2-fetch-cargo-vendor-util-v2/bin/fetch-cargo-vendor-util-v2", line 85, in download_tarball
    expected_checksum = pkg["checksum"]
                        ~~~^^^^^^^^^^^^
KeyError: 'checksum'
"""

The above exception was the direct cause of the following exception:

Traceback (most recent call last):
  File "/nix/store/16qir5ypw51gsc66zg6hg7rns07qf3n2-fetch-cargo-vendor-util-v2/bin/fetch-cargo-vendor-util-v2", line 417, in <module>
    main()
    ~~~~^^
  File "/nix/store/16qir5ypw51gsc66zg6hg7rns07qf3n2-fetch-cargo-vendor-util-v2/bin/fetch-cargo-vendor-util-v2", line 413, in main
    subcommand_func()
    ~~~~~~~~~~~~~~~^^
  File "/nix/store/16qir5ypw51gsc66zg6hg7rns07qf3n2-fetch-cargo-vendor-util-v2/bin/fetch-cargo-vendor-util-v2", line 404, in <lambda>
    "create-vendor-staging": lambda: create_vendor_staging(lockfile_path=Path(sys.argv[2]), out_dir=Path(sys.argv[3])),
                                     ~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/16qir5ypw51gsc66zg6hg7rns07qf3n2-fetch-cargo-vendor-util-v2/bin/fetch-cargo-vendor-util-v2", line 171, in create_vendor_staging
    pool.starmap(download_tarball, tarball_args_gen)
    ~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/kj7rkf8biblrkijayvj7kw0gxz9cz6hp-python3-3.13.12-env/lib/python3.13/multiprocessing/pool.py", line 375, in starmap
    return self._map_async(func, iterable, starmapstar, chunksize).get()
           ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^
  File "/nix/store/kj7rkf8biblrkijayvj7kw0gxz9cz6hp-python3-3.13.12-env/lib/python3.13/multiprocessing/pool.py", line 774, in get
    raise self._value
KeyError: 'checksum'
error: Cannot build '/nix/store/5aac90dw47imz2hxkxymwwllz7r978f9-pyrefly-1.0.0-vendor-staging.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/48xjrjllh178xilnx1q7qv5h24p3lxf1-pyrefly-1.0.0-vendor-staging
       Last 25 log lines:
       >                         ~~~^^^^^^^^^^^^
       > KeyError: 'checksum'
       > """
       >
       > The above exception was the direct cause of the following exception:
       >
       > Traceback (most recent call last):
       >   File "/nix/store/16qir5ypw51gsc66zg6hg7rns07qf3n2-fetch-cargo-vendor-util-v2/bin/fetch-cargo-vendor-util-v2", line 417, in <module>
       >     main()
       >     ~~~~^^
       >   File "/nix/store/16qir5ypw51gsc66zg6hg7rns07qf3n2-fetch-cargo-vendor-util-v2/bin/fetch-cargo-vendor-util-v2", line 413, in main
       >     subcommand_func()
       >     ~~~~~~~~~~~~~~~^^
       >   File "/nix/store/16qir5ypw51gsc66zg6hg7rns07qf3n2-fetch-cargo-vendor-util-v2/bin/fetch-cargo-vendor-util-v2", line 404, in <lambda>
       >     "create-vendor-staging": lambda: create_vendor_staging(lockfile_path=Path(sys.argv[2]), out_dir=Path(sys.argv[3])),
       >                                      ~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
       >   File "/nix/store/16qir5ypw51gsc66zg6hg7rns07qf3n2-fetch-cargo-vendor-util-v2/bin/fetch-cargo-vendor-util-v2", line 171, in create_vendor_staging
       >     pool.starmap(download_tarball, tarball_args_gen)
       >     ~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
       >   File "/nix/store/kj7rkf8biblrkijayvj7kw0gxz9cz6hp-python3-3.13.12-env/lib/python3.13/multiprocessing/pool.py", line 375, in starmap
       >     return self._map_async(func, iterable, starmapstar, chunksize).get()
       >            ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^
       >   File "/nix/store/kj7rkf8biblrkijayvj7kw0gxz9cz6hp-python3-3.13.12-env/lib/python3.13/multiprocessing/pool.py", line 774, in get
       >     raise self._value
       > KeyError: 'checksum'
       For full logs, run:
         nix log /nix/store/5aac90dw47imz2hxkxymwwllz7r978f9-pyrefly-1.0.0-vendor-staging.drv
error: Cannot build '/nix/store/w1apqjgscy04ivp5yvmjalhchv04042c-pyrefly-1.0.0-vendor.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/9hqlhaqmgwjc3w3hagd53lhj9ilz0ynw-pyrefly-1.0.0-vendor
error: Build failed due to failed dependency
error: Cannot build '/nix/store/qq73330yfq3yjvmm8dbkdci9nn1aj6rx-pyrefly-1.0.0.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/cz1fpbj1m49nqvcpkk7yj63ffd081bjw-pyrefly-1.0.0
error: Build failed due to failed dependency
```
EDIT: It was in fact an upstream error with a missing checksum line in Cargo.lock. https://github.com/facebook/pyrefly/issues/3383
