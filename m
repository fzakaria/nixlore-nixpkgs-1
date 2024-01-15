From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: ashuffle
Date: Mon, 15 Jan 2024 19:25:27 +0000
Message-ID: <281205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/281205
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Repro + logs
```
$ nix build nixpkgs/4e977402c72241d693221e73ad064628e08a81c6#ashuffle -L
...
ashuffle> [17/63] Compiling C++ object subprojects/absl/libabsl_strings.a.p/absl_strings_internal_damerau_levenshtein_distance.cc.o
ashuffle> FAILED: subprojects/absl/libabsl_strings.a.p/absl_strings_internal_damerau_levenshtein_distance.cc.o
ashuffle> g++ -Isubprojects/absl/libabsl_strings.a.p -Isubprojects/absl -I../subprojects/absl -Isubprojects/absl/__CMake_build -I../subprojects/absl/__CMake_build -fdiagnostics-color=always -D_FILE_OFFSET_BITS=64 -Wall -Winvalid-pch -Wextra -std=gnu++17 -Werror=switch -fno-omit-frame-pointer -Wcast-qual -Wconversion-null -Wformat-security -Wmissing-declarations -Woverlength-strings -Wpointer-arith -Wundef -Wunused-local-typedefs -Wunused-result -Wvarargs -Wvla -Wwrite-strings -DNOMINMAX -MD -MQ subprojects/absl/libabsl_strings.a.p/absl_strings_internal_damerau_levenshtein_distance.cc.o -MF subprojects/absl/libabsl_strings.a.p/absl_strings_internal_damerau_levenshtein_distance.cc.o.d -o subprojects/absl/libabsl_strings.a.p/absl_strings_internal_damerau_levenshtein_distance.cc.o -c ../subprojects/absl/absl/strings/internal/damerau_levenshtein_distance.cc
ashuffle> In file included from ../subprojects/absl/absl/strings/internal/damerau_levenshtein_distance.cc:15:
ashuffle> ../subprojects/absl/absl/strings/internal/damerau_levenshtein_distance.h:28:1: error: 'uint8_t' does not name a type
ashuffle>    28 | uint8_t CappedDamerauLevenshteinDistance(absl::string_view s1,
ashuffle>       | ^~~~~~~
ashuffle> ../subprojects/absl/absl/strings/internal/damerau_levenshtein_distance.h:22:1: note: 'uint8_t' is defined in header '<cstdint>'; did you forget to '#include <cstdint>'?
ashuffle>    21 | #include "absl/strings/string_view.h"
ashuffle>   +++ |+#include <cstdint>
ashuffle>    22 |
ashuffle> ../subprojects/absl/absl/strings/internal/damerau_levenshtein_distance.cc:34:1: error: 'uint8_t' does not name a type
ashuffle>    34 | uint8_t CappedDamerauLevenshteinDistance(absl::string_view s1,
ashuffle>       | ^~~~~~~
ashuffle> ../subprojects/absl/absl/strings/internal/damerau_levenshtein_distance.cc:19:1: note: 'uint8_t' is defined in header '<cstdint>'; did you forget to '#include <cstdint>'?
ashuffle>    18 | #include <array>
ashuffle>   +++ |+#include <cstdint>
ashuffle>    19 | #include <numeric>
ashuffle> [18/63] Linking static target subprojects/absl/libabsl_int128.a
ashuffle> [19/63] Compiling C++ object subprojects/absl/libabsl_base.a.p/absl_base_internal_spinlock.cc.o
ashuffle> [20/63] Compiling C++ object subprojects/absl/libabsl_strings.a.p/absl_strings_internal_stringify_sink.cc.o
ashuffle> [21/63] Compiling C++ object subprojects/absl/libabsl_hash.a.p/absl_hash_internal_hash.cc.o
ashuffle> [22/63] Compiling C++ object subprojects/absl/libabsl_strings.a.p/absl_strings_internal_charconv_parse.cc.o
ashuffle> [23/63] Compiling C++ object subprojects/absl/libabsl_strings.a.p/absl_strings_internal_memutil.cc.o
ashuffle> [24/63] Compiling C++ object subprojects/absl/libabsl_str_format_internal.a.p/absl_strings_internal_str_format_bind.cc.o
ashuffle> [25/63] Compiling C++ object subprojects/absl/libabsl_strings.a.p/absl_strings_match.cc.o
ashuffle> [26/63] Compiling C++ object subprojects/absl/libabsl_str_format_internal.a.p/absl_strings_internal_str_format_arg.cc.o
ashuffle> [27/63] Compiling C++ object subprojects/absl/libabsl_str_format_internal.a.p/absl_strings_internal_str_format_parser.cc.o
ashuffle> [28/63] Compiling C++ object subprojects/absl/libabsl_strings.a.p/absl_strings_charconv.cc.o
ashuffle> [29/63] Compiling C++ object subprojects/absl/libabsl_strings.a.p/absl_strings_escaping.cc.o
ashuffle> [30/63] Compiling C++ object subprojects/absl/libabsl_strings.a.p/absl_strings_internal_charconv_bigint.cc.o
ashuffle> [31/63] Compiling C++ object subprojects/absl/libabsl_str_format_internal.a.p/absl_strings_internal_str_format_float_conversion.cc.o
ashuffle> [32/63] Compiling C++ object subprojects/absl/libabsl_strings.a.p/absl_strings_numbers.cc.o
ashuffle> ninja: build stopped: subcommand failed.
```
### Additional context

This is an abseil bug, fixed in https://github.com/abseil/abseil-cpp/commit/2039d5dff0cef8fe3841519f0418caef6ec47d2d, which landed in ashuffle in https://github.com/joshkunz/ashuffle/commit/3115b89d24e59f957d4354efa02d701febbb515d (first release containing this fix is ashuffle v3.14.0, but nixpkgs is still on ashuffle 3.13.6).

https://github.com/NixOS/nixpkgs/pull/230842/ upgrades us to a version of ashuffle with the fix. So there's no action required here other than to get that PR merged. I just wanted to file this issue so other folks can discover this.
### Notify maintainers

@tcbravo

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.72, NixOS, 24.05 (Uakari), 24.05pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/nix/store/hzpsb4a07dxckvxvsj9mjbqkzzjg5gzk-8xdilkx5lgk0wgfb14wnwaj25nhk1lbi-nixos-unstable-patched`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/281205
