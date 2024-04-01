From: "500InternalError" <500InternalError@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: IBus module should not set `GTK_IM_MODULE = "ibus"` under gnome
Date: Mon, 01 Apr 2024 02:26:15 +0000
Message-ID: <300597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/300597
X-GitHub-Login: 500InternalError
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
IBus module sets `GTK_IM_MODULE = "ibus"`, which causes ibus still leave committed texts on screen in certain apps like gnome-console and nautilus under gnome.

This environment variable should not be set under gnome any longer as it seems that gnome now handles it properly, and setting this variable will break it. (According to [this](https://bugs.eclipse.org/bugs/show_bug.cgi?id=577230) and [this](https://discourse.ubuntu.com/t/ibus-no-more-gtk-im-module-ibus/17727))

### Steps To Reproduce
Steps to reproduce the behavior:
1. Launch gnome-console with `GTK_IM_MODULE=ibus kgx` and type some random texts, then press left shift.
2. Committed texts leave on screen

### Expected behavior
Committed texts should not leave on screen

### Screenshots
![894C94A188C24669A6BC3772FDAB7AEE](https://github.com/NixOS/nixpkgs/assets/39024699/4ce74ddc-0039-4d34-9714-eee8ba7b1949)

### Additional context
Add any other context about the problem here.

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.9.0-rc1, NixOS, 24.05 (Uakari), 24.05.20240329.d8fe5e6`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/cb1gs888vfqxawvc65q1dk6jzbayh3wz-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/300597
