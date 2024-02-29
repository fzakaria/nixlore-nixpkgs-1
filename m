From: "mailbun" <mailbun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Plasma 6 installation module missing qt6.qtimageformats by default
Date: Thu, 29 Feb 2024 18:26:24 +0000
Message-ID: <292375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292375
X-GitHub-Login: mailbun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Plasma 6 installation module is missing qt6.qtimageformats by default, which causes default image viewer, Gwenview, to not display some image formats.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Build a system with [services.xserver.desktopManager.plasma6.enable = true;](https://search.nixos.org/options?channel=unstable&from=0&size=50&sort=relevance&type=packages&query=plasma)
2. Try to open .webp file in Gwenview
3. It gives an error that format is not supported, which is [caused by lack of qtimageformats corresponding to qt version application uses](https://bugs.kde.org/show_bug.cgi?id=414800) (Gwenview was presumably updated to use qt6)

### Expected behavior

Gwenview is a standard image viewer of KDE, and it's expected to support as much formats as it can.

### Screenshots
![Gwenview errors when trying to open webp image. It says "Loading ‘おりん 2024.png.webp’ failed
Gwenview cannot display documents of type image/webp."](https://github.com/NixOS/nixpkgs/assets/65215026/1da1ce43-d007-4e32-b08f-0924557b11cd)

### Additional context
Installing qt6.imageformats in environment.systemPackages fixes this issue, and I don't know of reason to not include it into standard installation.

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.7.6, NixOS, 24.05 (Uakari), 24.05.20240229.575147a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos-23.05, nixos-hardware"`
 - nixpkgs: `/etc/channels/nixpkgs`

```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/292375
