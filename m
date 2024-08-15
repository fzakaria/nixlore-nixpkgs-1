From: "pan93412" <pan93412@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] bun: 1.1.20 -> 1.1.24
Date: Thu, 15 Aug 2024 15:32:09 +0000
Message-ID: <334890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334890
X-GitHub-Login: pan93412
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Upgrade Bun to 1.1.24.

Note that it is still segfaulting in aarch64-linux. Investigating why.
```
(lldb) run
Process 77994 launched: '/Users/pan93412/Developer/oss/nixpkgs/result/bin/bun' (aarch64)
Process 77994 stopped
* thread #1, name = 'bun', stop reason = signal SIGSEGV: address not mapped to object (fault address: 0x5878946c)
    frame #0: 0x0000fffff7fd0428 ld-linux-aarch64.so.1`_dl_check_map_versions + 1208
ld-linux-aarch64.so.1`_dl_check_map_versions:
->  0xfffff7fd0428 <+1208>: ldrh   w0, [x1, #0x4]
    0xfffff7fd042c <+1212>: ldr    w2, [x1, #0x10]
    0xfffff7fd0430 <+1216>: and    w0, w0, #0x7fff
    0xfffff7fd0434 <+1220>: cmp    w25, w0
```
## Things done

- Built on platform(s)
  - [x] x86_64-linux **Broken**
  - [x] aarch64-linux **Broken**
  - [ ] x86_64-darwin
  - [x] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [ ] `sandbox = true`
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [24.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) (or backporting [23.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) and [24.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2405.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/334890
base-commit: 35e0ed8d1875d2303fab9930c6eb205654a2f6a3
