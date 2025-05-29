From: "MithicSpirit" <MithicSpirit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mangohud: missing libX11.so
Date: Thu, 29 May 2025 03:25:31 +0000
Message-ID: <411956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/411956
X-GitHub-Login: MithicSpirit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

Launching something with mangohud results in errors and mangohud does not work. While it appears that libX11 is available in the build environment for mangohud, it does not know where to look for the .so during execution.

### Steps to reproduce

1. Run `mangohud vkcube`
2. Observe output
3. Overlay doesn't show up, and toggle_hud keybind does nothing
4. Repeat, but with the envvar `LD_LIBRARY_PATH=/nix/store/mpvxc1dbpnk74345lk69dw497iqcjvj0-libX11-1.8.12/lib` set (or whatever store path `xorg.libX11` evaluates to; make sure that package is already built as well). Everything works correcty now.

### Expected behaviour

Mangohud should have access to libX11.so.

### Screenshots

_No response_

### Relevant log output

```console
[2025-05-28 23:18:30.367] [MANGOHUD] [error] [loader_x11.cpp:19] Failed to open 64bit libX11.so.6: libX11.so.6: cannot open shared object file: No such file or directory
[2025-05-28 23:18:30.367] [MANGOHUD] [error] [shared_x11.cpp:23] X11 loader failed to load
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.29, NixOS, 25.11 (Xantusia), 25.11.20250525.62b852f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - nixpkgs: `/nix/store/nfqw3h3qc2mq37v6amw80b1rpi0g9x61-source`

### Notify maintainers

@kira-bruneau @zeratax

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
GitHub: https://github.com/NixOS/nixpkgs/issues/411956
