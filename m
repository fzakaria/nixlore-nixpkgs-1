From: "leon-erd" <leon-erd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: telegram-desktop: seg faults when going into settings
Date: Thu, 08 May 2025 18:33:31 +0000
Message-ID: <405320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/405320
X-GitHub-Login: leon-erd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

Crashes with a segmentation fault when trying to change settings.
Happens to both wrapped and non-wrapped.

### Steps to reproduce

1. go to settings
2. click on some category
3. crashes

### Expected behaviour

should not crash

### Screenshots

_No response_

### Relevant log output

```console
➜  ~ telegram-desktop
QPainter::begin: Paint device returned engine == 0, type: 2
QWidget::render: Cannot render with an inactive painter
kf.windowsystem: Could not find any platform plugin
[1]    162681 segmentation fault (core dumped)  telegram-desktop
➜  ~ .telegram-desktop-wrapped
qt.qpa.plugin: Could not find the Qt platform plugin "wayland" in ""
QPainter::begin: Paint device returned engine == 0, type: 2
QWidget::render: Cannot render with an inactive painter
kf.windowsystem: Could not find any platform plugin
[1]    163351 segmentation fault (core dumped)  .telegram-desktop-wrapped
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.14.5, NixOS, 25.05 (Warbler), 25.05.20250505.3730d8a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - channels(root): `"nixos-23.11"`
 - nixpkgs: `/nix/store/9rc9abg9f664bjfhzfp4cb8mrwh7b5y4-source`

### Notify maintainers

@NickCao 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/405320
