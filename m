From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fcitx5-configtool propagates some packages
Date: Wed, 06 Nov 2024 13:54:23 +0000
Message-ID: <354026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/354026
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`fcitx5-configtool` is installed by default when `fcitx5` is used. It propagates some packages, e.g. `kwallet` and `cups`, which pollutes the user environment, because it uses `kdePackages.callPackage`.

https://github.com/NixOS/nixpkgs/blob/9d1b71582777cf400aef1bc08645ad024d45e77e/pkgs/top-level/qt6-packages.nix#L40

### Steps To Reproduce
Steps to reproduce the behavior:
1. Add `qt6Packages.fcitx5-configtool` to `systemPackages` or set
```nix
i18n = {
  inputMethod = {
    enable = true;
    type = "fcitx5";
  };
};
```
3. The icon of cups shows up in the launcher
4. Or check `nix-support/propagated-user-env-packages` in `qt6Packages.fcitx5-configtool` directly

### Expected behavior
Unrelated packages should not be added to user environment. This is the point of NixOS.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.

### Notify maintainers

@NickCao @NixOS/qt-kde @K900

### Metadata

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/354026
