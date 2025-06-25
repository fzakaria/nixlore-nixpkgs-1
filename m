From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/xserver: keyboard compilation relies on the presence of `/bin/sh`
Date: Wed, 25 Jun 2025 10:07:10 +0000
Message-ID: <419829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/419829
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

Preface: I was experimenting with impermanence-like setup and mounted `/bin`, `/etc`, `/lib*`, `/srv` and `/usr` to tmpfs. Since `/etc` and `/usr` are always set as `neededForBoot` (and therefore were intact), `/lib*` are used purely for warnings, and `/srv` is empty, i only blame `/bin` (and, by extension, `/bin/sh`).

Bug itself: X server failed to launch. According to the logs (sadly, lost), it failed to compile keyboard layouts with `xkbcomp`. I don't know exactly, whether Xorg or xkbcomp failed (judging by the command, it was fed from stdin).

### Steps to reproduce

1. Remove `/bin/sh`
2. Run `sx dwm`

### Expected behaviour

Programs should not rely on `/bin/sh`

### Screenshots

_No response_

### Relevant log output

```console
sadly, none
```

### Additional context

Loosely related issue I've found on Arch forums (but you can see there what kinda errors I've seen): https://bbs.archlinux.org/viewtopic.php?id=54015

### System metadata

Typing from phone, sry

### Notify maintainers

Prolly random, but @quantenzitrone @K900 @trofi 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/419829
