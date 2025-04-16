From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: qt: should update to fix instability (notably in plasma: unsupported buffer GL_BACK_LEFT)
Date: Wed, 16 Apr 2025 07:46:08 +0000
Message-ID: <399100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/399100
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

In plasma, I often get errors in journalctl like:
```
kwin_wayland[2785]: kwin_scene_opengl: 0x2: GL_INVALID_OPERATION in glDrawBuffers(unsupported buffer GL_BACK_LEFT)
```
notably when I do alt-tab to switch tab (and I think it relates to most kwin animations). People reported also lot's of frame drops here due to this issue https://bugs.kde.org/show_bug.cgi?id=488860

**SOLUTION**

the bug is an upstream QT bug that is now fixed in Qt 6.8.3 according to https://bugreports.qt.io/browse/QTBUG-122819

### Steps to reproduce

- Get plasma
- start `journalctl -f`
- do Alt-tab, but keep it holded a few seconds. You will see many repetitions of the above error.

### Expected behaviour

No error nor frame drop

### Screenshots

_No response_

### Relevant log output

```console
kwin_wayland[2785]: kwin_scene_opengl: 0x2: GL_INVALID_OPERATION in glDrawBuffers(unsupported buffer GL_BACK_LEFT)
```

### Additional context

This relates to https://github.com/NixOS/nixpkgs/issues/361067

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.23, NixOS, 25.05 (Warbler), 25.05.20250412.2631b0b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.1`
 - nixpkgs: `/nix/store/5ds20jm3x2s4z7wn3581r6lc9ybmh45b-source`


### Notify maintainers

 @ttuegel @qknight @periklis @bkchr @nyanloutre @seqizz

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
GitHub: https://github.com/NixOS/nixpkgs/issues/399100
