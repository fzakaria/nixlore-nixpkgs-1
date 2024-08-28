From: "Tiecoon" <Tiecoon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: Kitty
Date: Wed, 28 Aug 2024 18:00:51 +0000
Message-ID: <337987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/337987
X-GitHub-Login: Tiecoon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build kitty on aarch64-darwin targeting nixpkgs current master (6f8da97) and nixpkgs-unstable

### Build log

```
error: builder for '/nix/store/awnxsi0x2wap2wb0pqlgbrjsxdsilm4g-kitty-0.36.1.drv' failed with exit code 1;
        last 10 log lines:
        > applying patch /nix/store/pq4w6nf0p1wrcwqmy1v4c1xybz2m11w4-disable-test_ssh_bootstrap_with_different_launchers.patch
        > patching file kitty_tests/ssh.py
        > Hunk #1 succeeded at 150 (offset -16 lines).
        > Running phase: updateAutotoolsGnuConfigScriptsPhase
        > install: skipping file '/dev/fd/63', as it was replaced while being copied
        > Running phase: configurePhase
        > install: skipping file '/dev/fd/63', as it was replaced while being copied
        > Running phase: buildPhase
        > install: skipping file '/dev/fd/63', as it was replaced while being copied
        > The font 'Symbols NERD Font Mono' was not found on your system, please install it
        For full logs, run 'nix log /nix/store/awnxsi0x2wap2wb0pqlgbrjsxdsilm4g-kitty-0.36.1.drv'.
```

### Additional context

Possibly due to nerdfont package variations on darwin

nerdfonts added by #336332 

### Notify maintainers

@fpletz @leiserfg 

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
nix-shell -p nix-info --run "nix-info -m"
  - system: "aarch64-darwin"
  - host os: Darwin 23.5.0, macOS 14.5
  - multi-user?: yes
  - sandbox: no
  - version: nix-env (Nix) 2.18.4
  - channels(root): "nixpkgs"
  - nixpkgs: /nix/var/nix/profiles/per-user/root/channels/nixpkgs
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/337987
