From: "sobornostea" <sobornostea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libreoffice-qt doesn't start
Date: Mon, 26 Feb 2024 13:17:09 +0000
Message-ID: <291571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/291571
X-GitHub-Login: sobornostea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Trying to run `libreoffice` (installed with the `libreoffice-qt` package) fails with the following error `Error: Can't find the tool "rr", --record option will be ignored.`

Starting a `nix shell` containing `rr` with `nix shell nixpkgs#rr` and running `libreoffice` in it fails with the following error :
```
rr needs /proc/sys/kernel/perf_event_paranoid <= 1, but it is 2.
Change it to 1, or use 'rr record -n' (slow).
Consider putting 'kernel.perf_event_paranoid = 1' in /etc/sysctl.d/10-rr.conf.
See 'man 8 sysctl', 'man 5 sysctl.d' (systemd systems)
and 'man 5 sysctl.conf' (non-systemd systems) for more details.
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. Add `libreoffice-qt` to your packages
2. Try to run `libreoffice`

### Expected behavior
LibreOffice starts

### Notify maintainers

@7c6f434c

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.7.6, NixOS, 24.05 (Uakari), 24.05.20240224.73de017`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"home-manager, nixos, nixos-hardware, plasma-manager"`
 - channels(sobornost): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/291571
