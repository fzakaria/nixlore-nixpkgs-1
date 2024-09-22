From: "Andrew15-5" <Andrew15-5@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: rustdesk-flutter misses some shared libraries (--tray flag doesn't work)
Date: Sun, 22 Sep 2024 01:37:58 +0000
Message-ID: <343631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/343631
X-GitHub-Login: Andrew15-5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

I installed rustdesk-flutter from unstable nixpkgs and tried to run `rustdesk --tray` (which I do on other OS):
```
thread '<unnamed>' panicked at /build/cargo-vendor-dir/libappindicator-sys-0.9.0/src/lib.rs:41:5:
Failed to load ayatana-appindicator3 or appindicator3 dynamic library
libayatana-appindicator3.so.1: cannot open shared object file: No such file or directory
libappindicator3.so.1: cannot open shared object file: No such file or directory
libayatana-appindicator3.so: cannot open shared object file: No such file or directory
libappindicator3.so: cannot open shared object file: No such file or directory
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
```
I then used this instead:
```nix
(rustdesk-flutter.overrideAttrs (previous: {
  postFixup = (previous.postFixup or "") + ''
    patchelf --add-rpath "${libayatana-appindicator}/lib" "$out/app/rustdesk"
  '';
}))
```
https://github.com/NixOS/nixpkgs/blob/944b2aea7f0a2d7c79f72468106bc5510cbf5101/pkgs/applications/networking/remote/rustdesk/default.nix#L152-L154

But the missing libraries error didn't go away. Maybe they must be copied to "$out/app/lib/"?

Package introduced: https://github.com/NixOS/nixpkgs/pull/286129.

### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix shell nixpkgs#rustdesk-flutter`
2. `rustdesk --tray`

### Expected behavior
The RustDesk app should start and add an icon to the system tray.

### Additional context
I'm in the process of configuring NixOS flake with home-manager.

### Notify maintainers

@dasj @ShamrockLee

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.51, NixOS, 24.05 (Uakari), 24.05.20240916.086b448`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - nixpkgs: `/nix/store/qkzr5clkyq7j6n43qs5ff73in6c3wacv-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/343631
