From: "0n-s" <0n-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: localsend: fails to launch
Date: Sun, 13 Oct 2024 20:30:15 +0000
Message-ID: <348345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/348345
X-GitHub-Login: 0n-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
localsend hangs on startup. The window never shows up. Here is a log:
```
$ localsend_app 

** (localsend_app:115217): WARNING **: 23:54:20.320: gtk.dart: failed to call method: No engine to send to

** (localsend_app:115217): WARNING **: 23:54:20.320: gtk.dart: failed to call method: No engine to send to

** (localsend_app:115217): WARNING **: 23:54:20.320: gtk.dart: failed to call method: No engine to send to

** (localsend_app:115217): WARNING **: 23:54:20.328: gtk.dart: failed to call method: No engine to send to
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. Run `localsend_app`.

### Expected behavior
LocalSend should run.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Unreproducible with Flatpak (tested).

This bug wasn't present with this derivation a few months ago; not sure about when exactly.

Reproducible with either `programs.localsend.enable` or `localsend` in `systemPackages`.

### Notify maintainers
@sikmir
@linsui
@pandapip1

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
this path will be fetched (0.02 MiB download, 0.06 MiB unpacked):
  /nix/store/91d27rjqlhkzx7mhzxrir1jcr40nyc7p-stdenv-linux
copying path '/nix/store/91d27rjqlhkzx7mhzxrir1jcr40nyc7p-stdenv-linux' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.11.2, NixOS, 24.11 (Vicuna), 24.11pre690827.5633bcff0c61`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.8`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/348345
