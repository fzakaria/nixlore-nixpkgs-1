From: "SebTM" <SebTM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: fprintd
Date: Tue, 09 Jul 2024 13:10:42 +0000
Message-ID: <325836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/325836
X-GitHub-Login: SebTM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build *fprintd*

Tried unstable, unstable - with recent update from master cherry-picked, unstable - with update from master and libfprint (https://github.com/NixOS/nixpkgs/pull/290242/) update.

I was able to disable the test for now with:
```
  mesonCheckFlags = [
    # PAM related checks are timing out
    "--no-suite" "fprintd:PAM" 
    "--no-suite" "fprintd:TestPamFprintd"
  ];
```
### Build log
```
[513/514] 🌔 fprintd:PAM / test_pam_fprintd                                                >
>>> MALLOC_CHECK_=2 LD_PRELOAD=/nix/store/mxwpyr3r263kvpxssjahspx1k8ch8599-libpam-wrapper-1>
 ✀
stderr:
PWRAP_DEBUG[<unknown> (8398)] - pwrap_init: Initialize pam_wrapper
PWRAP_DEBUG[<unknown> (8398)] - copy_confdir: Copy config files from /build/source/build/te>
PWRAP_DEBUG[<unknown> (8398)] - pwrap_init: Successfully initialized pam_wrapper
Traceback (most recent call last):
  File "/build/source/tests/pam/test_pam_fprintd.py", line 24, in <module>
    import pypamtest
ModuleNotFoundError: No module named 'pypamtest'


[514/514] 🌕 fprintd:dist / check-translations                                             >

Summary of Failures:

513/514 fprintd:PAM / test_pam_fprintd                                                     >

Ok:                 513
Expected Fail:      0
Fail:               1
Unexpected Pass:    0
Skipped:            0
Timeout:            0

Full log written to /build/source/build/meson-logs/testlog.txt
```
### Additional context

Add any other context about the problem here.

### Notify maintainers

@abbradar
@NickCao

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.9.7, NixOS, 24.11 (Vicuna), 24.11.20240708.3293c18`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.91.0-dev-pre20240707-d461cc1
System type: x86_64-linux
Additional system types: aarch64-linux, i686-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/sebtm/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/sebtm/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/sebtm/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/sebtm/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf:/nix/store/2jryjyb31ysbbgjbb9fbzw6gr43i7n20-gnome-settings-daemon-46.0/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/zxbyj8dw7wdxin0dpgiaxhqz00zm2krn-lix-2.91.0-dev-pre20240707-d461cc1/share`
 - nixpkgs: `/nix/store/4c8njin247c5dxnvr2ky6b216cxci05j-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/325836
