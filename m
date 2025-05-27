From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/console: useXkbConfig is broken
Date: Tue, 27 May 2025 12:34:51 +0000
Message-ID: <411374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/411374
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

All of a sudden, the following 2 settings:

```nix
    services.xserver.xkb.layout = "us,il";
    console.useXkbConfig = true;
```

Give this build error:

```
keymap> unknown keysym 'endash'
keymap> unknown keysym 'endash'
keymap> unknown keysym 'endash'
keymap> unknown keysym 'endash'
keymap> unknown keysym 'endash'
keymap> unknown keysym 'endash'
keymap> unknown keysym 'endash'
keymap> unknown keysym 'endash'
keymap> unknown keysym 'endash'
keymap> unknown keysym 'endash'
keymap> unknown keysym 'endash'
keymap> unknown keysym 'endash'
keymap> unknown keysym 'endash'
keymap> unknown keysym 'endash'
keymap> unknown keysym 'endash'
keymap> unknown keysym 'endash'
keymap> lk_add_key called with bad keycode -1
```

From this derivation:

https://github.com/NixOS/nixpkgs/blob/36454d7a460defc694c3538dc3b3339189666d61/nixos/modules/config/console.nix#L14-L23




### Steps to reproduce

I can reproduce this with:

```
$ nix run -Lf. ckbcomp -- -model pc104 -layout us,il -option terminate:ctrl_alt_bksp -variant '' > xkb-console-keymap.txt
$ nix shell -Lf. kbd --command loadkeys -b xkb-console-keymap.txt
```

I also had a slight suspicion in https://github.com/NixOS/nixpkgs/pull/369337, so I reverted it locally and I tried to run `nix shell -Lf. kbd --command loadkeys -b xkb-console-keymap.txt` and it didn't help.

### Expected behaviour

No build error.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

- https://github.com/NixOS/nixpkgs/pull/369337
- https://github.com/NixOS/nixpkgs/issues/182631

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.167.4-microsoft-standard-WSL2, NixOS, 25.05 (Warbler), 25.05.20250417.b024ced`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.1`
 - nixpkgs: `/nix/store/isfbldda5j8j6x3nbv1zim0c0dpf90v8-source`

### Notify maintainers

Notifying here people that might be relevant:

- @trofi per https://github.com/NixOS/nixpkgs/pull/369337
- @SuperSandro2000 & @kingarrrt per https://github.com/NixOS/nixpkgs/pull/271914

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/411374
