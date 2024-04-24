From: "saschagrunert" <saschagrunert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: s390x statically linked binaries terminate with segmentation fault
Date: Wed, 24 Apr 2024 07:54:12 +0000
Message-ID: <306473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/306473
X-GitHub-Login: saschagrunert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Statically linked binaries using `glibc.static` exit with `terminated by signal SIGSEGV (Address boundary error)`.

### Steps To Reproduce
Steps to reproduce the behavior using the demo project in https://github.com/saschagrunert/s390x-nix:

```bash
git clone https://github.com/saschagrunert/s390x-nix
cd s390x-nix 
# …
qemu-s390x result/bin/demo
# Segmentation fault (core dumped)
```

When removing the `CFLAGS ?= -static` in the `Makefile`, then it runs successfully:

```bash
nix-build nix
# …
qemu-s390x result/bin/demo
echo $?
# 0
```

It also works when using `s390x-unknown-linux-musl`.

### Expected behavior

That the statically linked binaries don't segfault.

### Screenshots
None
### Additional context
None
### Notify maintainers

@Ma27 @ConnorBaker @edolstra

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/306473
