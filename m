From: "GsakuL" <GsakuL@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: citrix_workspace
Date: Tue, 15 Oct 2024 19:49:15 +0000
Message-ID: <348868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/348868
X-GitHub-Login: GsakuL
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. use `citrix_workspace` (i.e. the "main"/"latest" one)
2. update channel `nixos-unstable` to rev `a3c0b3b21515f74fd2665903d4ce6bc4dc81c77c`
3. `sudo nixos-rebuild build --flake ~/mynix`

### Build log
`nix log  /nix/store/8h191qnqkib7zdmp26q5lhyghf2lxq3x-citrix-workspace-24.5.0.76.drv`
https://gist.github.com/GsakuL/4d67b55bc23428899aa9f08ec5575c64

error at the bottom:
```txt
...

auto-patchelf: 1 dependencies could not be satisfied
error: auto-patchelf could not satisfy dependency libogg.so.0 wanted by /nix/store/ms9j3ik2yfvdbxw1hqzii9a7azvnlg6d-citrix-workspace-24.5.0.76/opt/citrix-icaclient/VORBIS.DLL
auto-patchelf failed to find all the required dependencies.
Add the missing dependencies to --libs or use `--ignore-missing="foo.so.1 bar.so etc.so"`.
```
### Additional context

maybe see also #348866

also, is it normal, that the Citrix version reports itself as `24.5.0.76` even tho in nixpkgs it is `24.2.0.65`?
### Notify maintainers

@michaeladler

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.54, NixOS, 24.11 (Vicuna), 24.11.20241006.c31898a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.8`
 - nixpkgs: `/nix/store/rs4fjbnw4qx7ns2hzzrz2iz52va7vs5z-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/348868
