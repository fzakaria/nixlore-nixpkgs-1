From: "stelcodes" <stelcodes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mako: Missing `sh` dependency for event triggered `exec` functionality
Date: Wed, 21 Feb 2024 08:40:54 +0000
Message-ID: <290385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/290385
X-GitHub-Login: stelcodes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Mako needs to have `sh` in `PATH` while running in order to use the `exec` action after an event.

From `man 5 mako`:
```
When exec is used, the command will be executed in a POSIX shell. The shell variable id will be set to
the notification ID. For example, the following option will display an interactive action menu on middle click:

on-button-middle=exec makoctl menu -n "$id" dmenu -p 'Select action: '
```
Using mako the recommended way (installing the package and letting D-Bus start it when needed from the `fr.emersion.mako.service` D-Bus service file included in the package) results in Mako unable to use the `exec` action because `sh` is not available. It should be added to the `gappsWrapperArgs` runtime dependency list in the derivation.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Try to set-up a mako exec action:
```
on-button-right=exec ${pkgs.libnotify}/bin/notify-send Testing123
```
### Expected behavior
Mako should be able to `exec` commands.

### Screenshots
N/A

### Additional context
N/A

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.67-rt20, NixOS, 23.11 (Tapir), 23.11.20231220.d65bcea`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/nix/store/lnbafzxw52r0w55hwbcrsdkvk5fymv3l-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/290385
