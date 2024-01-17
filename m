From: "yshui" <yshui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: rustup should add gcroots for installed toolchains
Date: Wed, 17 Jan 2024 18:58:12 +0000
Message-ID: <281604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/281604
X-GitHub-Login: yshui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

~I am not sure if this is a nixos bug or a rustup bug.~ Toolchains installed by rustup has their dynamic linker set to the `ld.so` referenced from the rustup derivation. 

This means when rustup is updated, if the newer version references a newer `ld.so`, all currently installed toolchains will stop working.

Installed rust toolchains need to be gcroots to prevent this. 

### Steps To Reproduce

Steps to reproduce the behavior:
1. install a rustup toolchain
2. update rustup
3. `nix store gc`
4. existing toolchains broken

### Expected behavior

installed toolchains continue to work.

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.10-zen1, NixOS, 24.05 (Uakari), 24.05.20240115.c3e128f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos"`
 - channels(user): `"nixgl, nixpkgs"`
 - nixpkgs: `/nix/store/11zbgb8j7wnnccbbjcq0q556h28g7p4r-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/281604
