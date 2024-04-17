From: "mahmoud-moursy" <mahmoud-moursy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: limine
Date: Wed, 17 Apr 2024 08:32:58 +0000
Message-ID: <304746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/304746
X-GitHub-Login: mahmoud-moursy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. `nix-build https://github.com/NixOS/nixpkgs/archive/master.tar.gz --attr limine` (behaviour is the same when trying to `nix-shell -p limine`)
2. Fails finding a riscv64 cross compiler toolchain.

### Build log
https://gist.github.com/T-O-R-U-S/0ed1610aeb91216fd688153d67799940

### Additional context

It asks for a RISC-V compiler because the package is configured with the `--enable-all` flag, so it fails to compile if any architecture is missing. Can be worked around by just enabling it for the platform that you are targeting, so long as that isn't RISC-V...

P.S: I only tried with the `--enable-x86_64` flag, and it seems to compile alright with that, but not with RISC-V.

### Notify maintainers

@48cf
@phip1611 

Thank you.

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 23.0.0, macOS 14.0`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.21.1`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/304746
