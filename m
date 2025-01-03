From: "dpc" <dpc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `jemalloc` (`jemallocator`) C toolchain / compilation issues
Date: Fri, 03 Jan 2025 04:58:08 +0000
Message-ID: <370494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/370494
X-GitHub-Login: dpc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

It seems like [Rust `tikv-jemalloc-sys` crate fails on compilation of vendored C `jemalloc` code](https://github.com/tikv/jemallocator/issues/108),
but only on NixOS, only with newer C toolchains and only when optimizations are NOT enabled.

The developers investigating it point out to [odd behavior of the toolchains](https://github.com/tikv/jemallocator/issues/108#issuecomment-2550338214) suggesting some misconfiguration/misbehavior. I have been experiencing it with clang, some other user with gcc, but both of us are on NixOS, and problem doesn't repro on other distros as far as we can tell. (**Edit**: it does repro on other distros if Nix toolchain is used e.g. from a nix develop shell).

## Steps To Reproduce

Compile a Rust project using `tikv-jemalloc` crate in debug mode on NixOS.

## Expected behavior

It should compile.

## Screenshots

NA

## Additional context

NA

## Metadata

NA

## Notify maintainers

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/370494
