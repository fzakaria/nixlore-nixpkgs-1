From: "dzpao" <dzpao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: wechat-uos: Incorrect window instance icon in GNOME Dock and Alt+Tab switcher
Date: Tue, 03 Jun 2025 05:31:15 +0000
Message-ID: <413491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/413491
X-GitHub-Login: dzpao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

1. Incorrect Window Instance Icon
* ✅ Application grid (Super+A) shows correct WeChat icon
* ✅ Pinned Dock icon appears correct initially
* ❌ When launched:
  - New window creates a separate Dock entry with GNOME's fallback icon (generic application symbol)
  - Instead of merging with pinned icon and showing activity dot indicator
  - Results in two distinct Dock icons: pinned (correct) + running instance (incorrect)
2. Alt+Tab Icon Issue
* ❌ Window switcher (Alt+Tab) displays GNOME fallback icon for WeChat windows
* ✅ Expected: Should show official WeChat icon matching application grid
* Behavior Impact
  - Breaks GNOME's single-app identity principle
  - Prevents proper window grouping in Dock
  - Visual inconsistency in task switching



### Steps to reproduce

1. Install wechat-uos
2. Open application grid (Super+A) → Observe correct WeChat icon
3. Pin WeChat to Dock → Icon remains correct
4. Launch WeChat → Observe:
  - New Dock entry appears with generic icon
  - Two separate Dock icons exist (correct pinned + generic running)
5. Press Alt+Tab → See generic icon for WeChat window

### Expected behaviour

Single Application Identity in Dock and Consistent Icon Propagation.

### Screenshots

![Image](https://github.com/user-attachments/assets/d8799fda-72af-4778-a981-1deeae78fd79)

![Image](https://github.com/user-attachments/assets/025f5009-8533-4d80-bdf9-0036f4e59652)

### Relevant log output

```console
fish ❯ xprop | grep -e "WM_CLASS" -e "_NET_WM_ICON"
_NET_WM_ICON_NAME(UTF8_STRING) =
WM_CLASS(STRING) = "wechat", "wechat"
```

### Additional context

```
fish ❯ cat $(grep -l "wechat" /run/current-system/sw/share/applications/*)
[Desktop Entry]
Name=微信
GenericName=WeChat
Exec=/nix/store/1bflpdq42qhcvm4kb4ywimjvsqcprvvh-wechat-uos-4.0.1.12/bin/wechat-uos -- %U
StartupNotify=true
Terminal=false
Icon=com.tencent.wechat
Type=Application
Categories=Chat;
Comment=微信桌面版
```

### System metadata

fish ❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.31, NixOS, 25.11 (Xantusia), 25.11.20250531.910796c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - channels(root): `"nixos-25.05"`
 - nixpkgs: `/nix/store/dax78flrvcdir20swzlcm64va09nh5x8-source`

### Notify maintainers

@pokon548 @xddxdd  

Thank you!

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
GitHub: https://github.com/NixOS/nixpkgs/issues/413491
