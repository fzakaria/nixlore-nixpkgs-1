From: "pmarreck" <pmarreck@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: angband (due to missing X11 header/library); possibly easy fix?
Date: Mon, 22 Jan 2024 15:29:36 +0000
Message-ID: <282926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/282926
X-GitHub-Login: pmarreck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build angband

### Build log
```
bash> nix profile install nixpkgs#angband
error: builder for '/nix/store/9c8dp0jgyacz45lxp4qdch99n5hcnf3x-angband-4.2.5.drv' failed with exit code 2;
       last 10 log lines:
       > Successfully compiled main-gcu.c.
       > main-x11.c:110:10: fatal error: 'X11/Xlib.h' file not found
       > #include <X11/Xlib.h>
       >          ^~~~~~~~~~~~
       > 1 error generated.
       > Failed to compile main-x11.c!
       > make[3]: *** [../mk/buildsys.mk:383: main-x11.o] Error 1
       > make[2]: *** [../mk/buildsys.mk:137: all] Error 2
       > make[1]: *** [mk/buildsys.mk:144: subdirs] Error 2
       > make: *** [mk/buildsys.mk:135: all] Error 2
       For full logs, run 'nix log /nix/store/9c8dp0jgyacz45lxp4qdch99n5hcnf3x-angband-4.2.5.drv'.
```
### Additional context

macOS Sonoma 14.3

### Notify maintainers

@kenranunderscore

### Metadata
```console
[pmarreck@nixnerds:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 23.3.0, macOS 14.3`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.18.1`
 - channels(pmarreck): `""`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/282926
