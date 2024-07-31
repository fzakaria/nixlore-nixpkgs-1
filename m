From: "janydoe" <janydoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: BUG: Sniffnet fails to run due to libxkbcommon-x11.so not found
Date: Wed, 31 Jul 2024 14:26:45 +0000
Message-ID: <331307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/331307
X-GitHub-Login: janydoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Sniffnet fails to run.

### Steps To Reproduce
Steps to reproduce the behavior:
1. start sniffnet from cmdline
2. it errors out with following:

```
thread 'main' panicked at /build/sniffnet-1.3.0-vendor.tar.gz/xkbcommon-dl/src/x11.rs:59:28:
Library libxkbcommon-x11.so could not be loaded.
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
```

### Expected behavior
Should work without error.

### Notify maintainers


cc @figsoda

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.43, NixOS, 24.05 (Uakari), 24.05.20240727.8c50662`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - channels(janabhumi): `"home-manager, nixpkgs"`
 - channels(root): `"nixos"`
 - channels(jan): `"home-manager, nixpkgs"`
 - nixpkgs: `/home/jan/.nix-defexpr/channels/nixpkgs`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/331307
