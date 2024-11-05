From: "jalil-salame" <jalil-salame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: input-leap missing `qtwayland` buildInput
Date: Tue, 05 Nov 2024 08:16:31 +0000
Message-ID: <353774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/353774
X-GitHub-Login: jalil-salame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
As described on [the manual](https://nixos.org/manual/nixpkgs/unstable/#qt-default-nix) Qt 6 apps should include `qtwayland` in their `buildInputs` on linux. Otherwise the application crashes

### Steps To Reproduce
Steps to reproduce the behavior:
1. Run `input-leap` under wayland (`nix run nixpkgs/nixpkgs-unstable#input-leap`)
2. See it core dump:
    ```console
    $ nix run nixpkgs/nixpkgs-unstable#input-leap nixpkgs/nixpkgs-unstable#kdePackages.qtwayland
    qt.qpa.plugin: Could not find the Qt platform plugin "wayland" in ""
    zsh: segmentation fault (core dumped)  nix run nixpkgs/nixpkgs-unstable#input-leap
    ```

### Expected behavior
Input leap should run properly under wayland.

### Additional context
Packaging guidelines for Qt 6 Apps: https://nixos.org/manual/nixpkgs/unstable/#qt-default-nix

### Notify maintainers

@kovirobi @phryneas @twey @shymega

### Metadata

```console
$ nix run nixpkgs#nix-info -- -m
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.57, NixOS, 24.05 (Uakari), 24.05.20241020.8917291`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.91.0
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/jalil/.config/nix/nix.conf:/nix/store/m0ndjgn8a2x97g52sjixgbjnmpdwjyii-stylix-kde-config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/jalil/.local/share/flatpak/exports/etc/xdg/nix/nix.conf:/var/lib/flatpak/exports/etc/xdg/nix/nix.conf:/home/jalil/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/jalil/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/jalil/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/ndg5v9y81lchij6mkl4i0k2vbjhw88k9-lix-2.91.0/share`
 - nixpkgs: `/nix/store/2iip9qgn6k4if6q97pp1x3bcblc56jr3-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/353774
