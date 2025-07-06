From: "cornservant" <cornservant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vesktop: ime support (fcitx) broken on electron 35 and Niri
Date: Sun, 06 Jul 2025 02:53:41 +0000
Message-ID: <422842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/422842
X-GitHub-Login: cornservant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

I cannot use Fcitx within Vesktop.

In other Electron-based apps like Element this is no problem.

### Steps to reproduce

1. Use Niri
     - NOTE: this Bug doesn't occur within a Plasma Wayland session
2. Setup Fcitx (with multiple input methods, e.g. English, German, Japanese) and check that it works with `element-desktop`:
     - You can switch input methods by hotkey (e.g. Super+Space)
     - Fcitx provides a system tray item and it can be used to switch input methods
4. Open Vesktop and try to use different input methods. Result:
    - It's not possible to change the input method within Vesktop via shortcuts
    - The Super+Space hotkey merely inserts a space character instead of switching between input methods
    - Changing the input method via the system tray doesn't affect Vesktop

### Expected behaviour

It should be possible to use different input methods just like in `element-desktop`

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

Workarounds:

1. By Override: Replace `pkgs.vesktop` with `(pkgs.vesktop.override { electron = pkgs.electron_36; })`. Version 1.5.7 of Vesktop should be using Electron 36 anyway, instead of Electron 35 ( according to https://github.com/Vencord/Vesktop/commit/e760e58ed7d6a47f0b0e15b585a6a21bdb4b94fc )
2. By launching Vesktop with `env NIXOS_OZONE_WL=1 vesktop --wayland-text-input-version=3`. This approach is not recommended as this would not work well with other compositors like kwin according to https://fcitx-im.org/wiki/Using_Fcitx_5_on_Wayland#Chromium_.2F_Electron 

### System metadata


```
OS: NixOS 25.05 (Warbler) x86_64
Kernel: Linux csl 6.15.2
Vesktop Version: Vesktop v1.5.7
Compositor: niri 25.05.1
```

### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/422842
