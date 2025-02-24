From: "knl" <knl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gitFull: fails to build due to previously applied gitk patch
Date: Mon, 24 Feb 2025 12:56:02 +0000
Message-ID: <384758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/384758
X-GitHub-Login: knl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

When I try to build gitFull, I get:

```
❯ nix-build . -A gitAndTools.gitFull
this derivation will be built:
  /nix/store/w0sqi44nwb7cpb3nkv76gr1qswpnpk2z-git-with-svn-2.48.1.drv
building '/nix/store/w0sqi44nwb7cpb3nkv76gr1qswpnpk2z-git-with-svn-2.48.1.drv'...
Running phase: unpackPhase
unpacking source archive /nix/store/2zlsprmcs5v91vn7zw1355d2p1rsx22n-git-2.48.1.tar.xz
source root is git-2.48.1
setting SOURCE_DATE_EPOCH to timestamp 1736806698 of file "git-2.48.1/xdiff/xutils.h"
Running phase: patchPhase
applying patch /nix/store/j6vpikcvv4ry0pwalvpz1m65k2wckavl-docbook2texi.patch
patching file Documentation/Makefile
Hunk #1 succeeded at 170 (offset 38 lines).
Hunk #2 succeeded at 247 (offset -3 lines).
Hunk #3 succeeded at 263 (offset -3 lines).
applying patch /nix/store/xprdd33cnqprwk19lxi57h907fz7xic2-git-sh-i18n.patch
patching file git-sh-i18n.sh
Hunk #1 succeeded at 23 (offset -3 lines).
Hunk #2 succeeded at 40 (offset -3 lines).
applying patch /nix/store/khf1qm2gppz8lb45lx2kp91xknmrcrl1-git-send-email-honor-PATH.patch
patching file Documentation/git-send-email.txt
Hunk #1 succeeded at 233 (offset 13 lines).
patching file git-send-email.perl
Hunk #1 succeeded at 1091 (offset 25 lines).
applying patch /nix/store/559ajlir5yfj4rbs7165piq57h9ir5pd-installCheck-path.patch
patching file t/test-lib.sh
Hunk #1 succeeded at 1393 (offset 166 lines).
applying patch /nix/store/963sllv2zqz41z4c131cxvhdfaf2ci3a-ssh-path.patch
patching file connect.c
Hunk #1 succeeded at 1379 (offset 196 lines).
patching file git-gui/lib/remote_add.tcl
applying patch /nix/store/2dda7gpnjlfd5brl0cxvv71l8ax73jc7-gitk_check_main_window_visibility_before_waiting_for_it_to_show.patch
patching file gitk-git/gitk
Reversed (or previously applied) patch detected!  Assume -R? [n]
Apply anyway? [n]
Skipping patch.
1 out of 1 hunk ignored -- saving rejects to file gitk-git/gitk.rej
error: builder for '/nix/store/w0sqi44nwb7cpb3nkv76gr1qswpnpk2z-git-with-svn-2.48.1.drv' failed with exit code 1;
       last 25 log lines:
       > Hunk #1 succeeded at 170 (offset 38 lines).
       > Hunk #2 succeeded at 247 (offset -3 lines).
       > Hunk #3 succeeded at 263 (offset -3 lines).
       > applying patch /nix/store/xprdd33cnqprwk19lxi57h907fz7xic2-git-sh-i18n.patch
       > patching file git-sh-i18n.sh
       > Hunk #1 succeeded at 23 (offset -3 lines).
       > Hunk #2 succeeded at 40 (offset -3 lines).
       > applying patch /nix/store/khf1qm2gppz8lb45lx2kp91xknmrcrl1-git-send-email-honor-PATH.patch
       > patching file Documentation/git-send-email.txt
       > Hunk #1 succeeded at 233 (offset 13 lines).
       > patching file git-send-email.perl
       > Hunk #1 succeeded at 1091 (offset 25 lines).
       > applying patch /nix/store/559ajlir5yfj4rbs7165piq57h9ir5pd-installCheck-path.patch
       > patching file t/test-lib.sh
       > Hunk #1 succeeded at 1393 (offset 166 lines).
       > applying patch /nix/store/963sllv2zqz41z4c131cxvhdfaf2ci3a-ssh-path.patch
       > patching file connect.c
       > Hunk #1 succeeded at 1379 (offset 196 lines).
       > patching file git-gui/lib/remote_add.tcl
       > applying patch /nix/store/2dda7gpnjlfd5brl0cxvv71l8ax73jc7-gitk_check_main_window_visibility_before_waiting_for_it_to_show.patch
       > patching file gitk-git/gitk
       > Reversed (or previously applied) patch detected!  Assume -R? [n]
       > Apply anyway? [n]
       > Skipping patch.
       > 1 out of 1 hunk ignored -- saving rejects to file gitk-git/gitk.rej
       For full logs, run 'nix log /nix/store/w0sqi44nwb7cpb3nkv76gr1qswpnpk2z-git-with-svn-2.48.1.drv'.
```

### Steps to reproduce

```
nix-build . -A gitAndTools.gitFull
```

### Expected behaviour

gitFull builds

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

```
 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.2.0, macOS 15.2`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.24.10`
 - nixpkgs: `/nix/store/9p2lyfcb8igkvhgpi6qxz9n3cs7isijj-nixpkgs-src`
```

### Notify maintainers

@primeos @wmertens @globin @kashw2 
---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/384758
