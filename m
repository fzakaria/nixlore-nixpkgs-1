From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: libtorrent-rasterbar-2_0_x (with GCC 14)
Date: Fri, 22 Nov 2024 13:43:14 +0000
Message-ID: <358143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/358143
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Steps To Reproduce

1. build `libtorrent-rasterbar-2_0_x` on staging (or the gcc14Stdenv)

## Build log

Build Log
```
In file included from include/boost/cstdfloat.hpp:22,
                 from include/boost/multiprecision/detail/float128_functions.hpp:15,
                 from include/boost/multiprecision/detail/fpclassify.hpp:13,
                 from include/boost/multiprecision/detail/default_ops.hpp:15,
                 from include/boost/multiprecision/detail/generic_interconvert.hpp:12,
                 from include/boost/multiprecision/number.hpp:12,
                 from include/boost/multiprecision/cpp_int.hpp:19,
                 from /build/source/include/libtorrent/pe_crypto.hpp:43,
                 from /build/source/include/libtorrent/bt_peer_connection.hpp:59,
                 from /build/source/src/bt_peer_connection.cpp:51:
include/boost/math/cstdfloat/cstdfloat_limits.hpp:46: error: redefinition of 'class std::numeric_limits<__float128>'
In file included from /nix/store/gvb0rm8i94cvh1ksh7n4cm7vzgdbc1fp-gcc-14-20241116/include/c++/14-20241116/bits/chrono.h:39,
                 from /nix/store/gvb0rm8i94cvh1ksh7n4cm7vzgdbc1fp-gcc-14-20241116/include/c++/14-20241116/mutex:43,
                 from include/boost/system/detail/error_category_impl.hpp:104,
                 from include/boost/system/error_category.hpp:11,
                 from include/boost/system/error_code.hpp:14,
                 from /build/source/include/libtorrent/error_code.hpp:41,
                 from /build/source/include/libtorrent/hex.hpp:38,
                 from /build/source/src/bt_peer_connection.cpp:48:
/nix/store/gvb0rm8i94cvh1ksh7n4cm7vzgdbc1fp-gcc-14-20241116/include/c++/14-20241116/limits:2089:12: note: previous definition of 'class std::numeric_limits<__float128>'
 2089 |     struct numeric_limits<__float128>
      |            ^~~~~~~~~~~~~~~~~~~~~~~~~~
```
## Additional context

Upstream issue https://github.com/arvidn/libtorrent/issues/7454

Regression from #356812, I guess

## Metadata

doesn't matter

## Notify maintainers

no maintainers

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/358143
