From: "nbCloud91" <nbCloud91@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: BUG: Sniffnet fails to run on Wayland due to not linking libwayland
Date: Wed, 05 Jun 2024 15:40:05 +0000
Message-ID: <317482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/317482
X-GitHub-Login: nbCloud91
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Sniffnet fails to run on Wayland

### Steps To Reproduce
Steps to reproduce the behavior:
1. start Sniffnet from cmdline
2. it errors out with following:

```
thread 'main' panicked at /build/sniffnet-1.3.0-vendor.tar.gz/iced_winit/src/application.rs:119:10:
Create event loop: Os(OsError { line: 80, file: "/build/sniffnet-1.3.0-vendor.tar.gz/winit/src/platform_impl/linux/wayland/event_loop/mod.rs", error: WaylandError(Connection(NoWaylandLib)) })
stack backtrace:
   0: rust_begin_unwind
   1: core::panicking::panic_fmt
   2: core::result::unwrap_failed
   3: iced_winit::application::run
   4: sniffnet::main
```

### Expected behavior
Should work without error.

### Additional context
Similar problem with another iced based app (universal-android-debloater) was solved by linking libwayland. https://github.com/NixOS/nixpkgs/pull/307466

### Notify maintainers

cc @figsoda 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.32, NixOS, 24.11 (Vicuña), 24.11pre633517.57610d2f8f09`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - channels(root): `"nixos"`
 - channels(username): `"home-manager"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/317482
