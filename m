From: "ilyagr" <ilyagr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: folly 2024.11.18 (and therefore watchman) stopped compiling on darwin
Date: Fri, 27 Dec 2024 07:38:21 +0000
Message-ID: <368501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368501
X-GitHub-Login: ilyagr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Steps To Reproduce

Steps to reproduce the behavior:

1. build folly 2024.11.18 (in unstable since a few days ago)

## Build log

See <https://gist.github.com/ilyagr/6563926a723ed3f6e8dd121e758cd9bd>

## Additional context

The build chugged along for a couple of minutes, then 2 instances of `clang++` took 2 *hours* at 100% CPU utilization (single core) before failing.

The problem is with some dependency, a few days ago the same version of folly compiled fine. (`github:NixOS/nixpkgs/nixpkgs-unstable` as of 2024-12-23 20:55 was the last successful time it compiled successfully for me)

I suspect #361878 maybe.

## Metadata
```
 - system: `"aarch64-darwin"`
 - host os: `Darwin 23.6.0, macOS 14.7.2`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.24.11`
 - nixpkgs: `/nix/store/1jphxmkkqvz69yg0fq6z69dcpfkyy0l9-source`
```
## Notify maintainers

@emilazy
@techknowlogick
@K900

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/368501
