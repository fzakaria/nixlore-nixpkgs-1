From: "ChrisOboe" <ChrisOboe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: bambu-studio
Date: Mon, 30 Dec 2024 11:53:56 +0000
Message-ID: <369370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/369370
X-GitHub-Login: ChrisOboe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Steps To Reproduce

Steps to reproduce the behavior:

1. build bambu-studio

## Build log

embedding this huge build log in github collapsable seems to break the other markdown somehow.
so here is the log uploaded to a paste service: https://justpaste.it/hvfvq
the relevant line is mainly this: include/boost/math/cstdfloat/cstdfloat_limits.hpp:45:13: error: redefinition of 'class std::numeric_limits<__float128>'

## Additional context

related to https://github.com/NixOS/nixpkgs/pull/356812
bambu-studio seems to depend on boost 180 which doesn't build with gcc 14. https://github.com/boostorg/math/issues/992
upstream boost fixed version 185.

maybe this should be fixed in boost < 185 packages instead of  bambu-studio since this bug may happen in any software using some boost headers with boost <185 and gcc >= 14.

## Metadata

nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.5-xanmod1, NixOS, 25.05 (Warbler), 25.05.20241219.d70bd19`

 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - channels(chris): `""`
 - nixpkgs: `/nix/store/8fwsiv0hd7nw1brkvka0jf1frk3m7qkr-source`

## Notify maintainers

bambu-studio
@zhaofengli
@dsluijk
boost
@hjones2199

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/369370
