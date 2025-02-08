From: "libewa" <libewa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: imhex: Does not build with wayland support
Date: Sat, 08 Feb 2025 12:49:44 +0000
Message-ID: <380352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/380352
X-GitHub-Login: libewa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

When run on Hyprland, imhex does not support fractional scaling, indicating that it is using Xwayland. According to https://github.com/WerWolv/ImHex/issues/1941, this is not because of imhex, but because of the `glfw3` library used to build. So it seems like nixpkgs has different libraries for `glfw` (on X11), and `glfw-wayland`. I am not proficient enough, however, to fully diagnose or fix this myself.

### Steps to reproduce

use wayland with xwayland installed

```shellsession
$ nix shell nixpkgs#imhex
$ imhex
```

observe missing fractional scaling (up to unreadable fonts)

### Expected behaviour

ImHex should use native Wayland, supporting fractional scaling

### Screenshots

![Image](https://github.com/user-attachments/assets/96e432d7-fd30-4d30-96fb-8179afda6812)

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.69, NixOS, 25.05 (Warbler), 25.05.20250104.8f3e1f8`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - nixpkgs: `/nix/store/khbvilmsrv4l69nwd52h27j1mp44a0xi-source`

### Notify maintainers

@kashw2 
@cafkafk 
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
GitHub: https://github.com/NixOS/nixpkgs/issues/380352
