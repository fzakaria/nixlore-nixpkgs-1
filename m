From: "m4r1vs" <m4r1vs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: rofi and rofi-wayland: Regression: Alt key not working in keybinds.
Date: Sat, 26 Apr 2025 13:34:04 +0000
Message-ID: <402031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/402031
X-GitHub-Login: m4r1vs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

After a recent update of some dependency of both rofi and rofi-wayland, using Alt as a keybind does not work anymore. I have confirmed that using b024ced1aac25639f8ca8fdfc2f8c4fbd66c48ef for everything except rofi and using 063dece00c5a77e4a0ea24e5e5a5bd75232806f8 for rofi/rofi-wayland works.

### Steps to reproduce

1. Install rofi on X11 or rofi-wayland on Wayland from nixpkgs b024ced1aac25639f8ca8fdfc2f8c4fbd66c48ef or later.
2. Try to press Alt+b (default bind for deleting a word) or using a custom Alt+X keybind.
3. Notice that rofi simply takes "b" (or "X") as an input instead of triggering the bound action.

### Expected behaviour

Keybind working

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

I have confirmed that it happens on both X11 and Wayland. I have also confirmed that rofi itself was not updated but the issue is directly solved by reverting to rofi from an earlier commit to nixpkgs.

Candidates for causing the issue could be:
```
xcb-imdkit,
xcb-util-cursor,
xcbutilkeysyms,
xcbutil,
xcbutilwm,
xcbutilxrm,
libxkbcommon,
```
But not 100% sure

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.24, NixOS, 25.05 (Warbler), 25.05.20250424.f771eb4`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.2`
 - nixpkgs: `/nix/store/707m8gfbdyxhg1sgkiw5x9zh84ya012r-source`



### Notify maintainers

@bew 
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
GitHub: https://github.com/NixOS/nixpkgs/issues/402031
