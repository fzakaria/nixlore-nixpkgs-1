From: "vikanezrimaya" <vikanezrimaya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: rspamd (on aarch64-linux)
Date: Thu, 02 Jan 2025 04:50:57 +0000
Message-ID: <370123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/370123
X-GitHub-Login: vikanezrimaya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Steps To Reproduce

Steps to reproduce the behavior:

1. `nix build github:nixos/nixpkgs/88195a94f390381c6afcdaa933c2f6ff93959cb4#rspamd`

## Build log
https://gist.github.com/vikanezrimaya/6a137545b238102e23388efd54b7ec43

## Additional context

Of particular interest:
```
In file included from /build/source/src/rspamd.c:21:
/build/source/src/rspamd.c: In function 'main':
/build/source/src/rspamd.c:1555:53: error: implicit declaration of function 'rspamd_fast_utf8_library_impl_name' [-Wimplicit-function-declaration[https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wimplicit-function-declaration]]
 1555 |         msg_info_main("simdutf implementation: %s", rspamd_fast_utf8_library_impl_name());
      |                                                     ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
```
Downgrading stdenv to `gcc13Stdenv` via `rspamd.override { stdenv = gcc13Stdenv; }` seems to resolve the build failure. Other similar issues have been discovered and filed, related to the recent staging cycle, which bumped the default GCC version in the stdenv.

## Notify maintainers
cc @avnik @fpletz @globin @nlewo

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/370123
