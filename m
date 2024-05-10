From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] {rmfakecloud, libbpf, pahole, bcc, bpftrace}: migrate to by-name
Date: Fri, 10 May 2024 12:33:00 +0000
Message-ID: <310571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310571
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Migrate all the packages I actively maintain to by-name, partly because it'll allow usage of the new merge bot, partly because I find by-name easier to work with and it looks like it's the direction nixpkgs is taking right now.

I wasn't quite sure what to do with bcc/bpftrace for the llvmPackages override, explicitly setting llvmPackages_16 in the package.nix could work but it feels cleaner to just keep them in the top level all-packages.nix, and others have been doing that so I've done the same.
I've got an update for llvmPackages_17 queued that I'll submit after this is closed (although honestly not sure if we want it before 24.05 branches -- gut feeling says we probably should because it's the default linux llvm version and anything not using the default takes up space if it's the only thing that needs it)

Since I'm far from the only maintainers on these, feel free to chip in if any of you prefer the current paths, I can drop any or all the patches.

This should come with 0 rebuilds.

(note libbpf 1.4.1 update in staging touches the same file, but since it's a pure rename git should figure it out when merging staging into master with no conflict)

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/310571
base-commit: 9ea77891fda9dc4b9de9cfe2df865d4f8f620999
