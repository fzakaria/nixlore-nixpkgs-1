From: "purcell" <purcell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: btop
Date: Mon, 15 Jan 2024 15:42:12 +0000
Message-ID: <281158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/281158
X-GitHub-Login: purcell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Using nixpkgs-unstable rev. 5614bd58587f1337aca11d7b2bdfcca4ca44fccc.

Steps to reproduce the behavior:
1. `nix-build -A btop`

### Build log
```
       last 10 log lines:
       > LDCXXFLAGS :| -pthread -D_FORTIFY_SOURCE=2 -D_GLIBCXX_ASSERTIONS -fexceptions -fstack-clash-protection  -F/nix/store/bz6521203ia6vasgwkc8y8r7y57bllnh-apple-framework-IOKit-11.0.0/Library/Frameworks/ -framework IOKit -framework CoreFoundation -Wno-format-truncation
       > CXXFLAGS   +| $(REQFLAGS) $(LDCXXFLAGS) $(OPTFLAGS) $(WARNFLAGS)
       > LDFLAGS    +| $(LDCXXFLAGS) $(OPTFLAGS) $(WARNFLAGS)
       >
       > Building btop++ (v1.2.13) macos arm64
       > Compiling src/btop.cpp
       > clang-16: error: unknown argument: '-ftree-loop-vectorize'
       > clang-16: warning: -framework IOKit: 'linker' input unused [-Wunused-command-line-argument]
       > clang-16: warning: -framework CoreFoundation: 'linker' input unused [-Wunused-command-line-argument]
       > make: *** [Makefile:274: obj/btop.o] Error 1
```
### Additional context

n/a

### Notify maintainers

### Metadata

- system: `"aarch64-darwin"`
 - host os: `Darwin 23.1.0, macOS 14.1.2`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/g16z4fs1mrbkxc4x6wm8xbrh13nc7aw4-source`

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/281158
