From: "Tubo" <Tubo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Fcitx5 shows blank emoji on Plasma6
Date: Sat, 24 Aug 2024 11:01:23 +0000
Message-ID: <336989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/336989
X-GitHub-Login: Tubo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
A clear and concise description of what the bug is.

### Steps To Reproduce
Steps to reproduce the behavior:
0. Install all the relevant fonts.
1. Install any input method on Fcitx5 such as Pinyin or Rime using my config as below (default for plasma6)
2. Make sure `waylandFrontend` is `true` so *_IM_MODULE are unset as per Fcitx for wayland documentation
3. Type something that prompts an emoji, for example, type "a"

Strangely, if I set `waylandFrontend` to `false`, and `virtual keyboards` to `None` in Settings, then text emoji show correctly.

### Expected behavior
Input panel shows an emoji.

### Screenshots
![image](https://github.com/user-attachments/assets/13eff203-ac47-433f-8e18-9b18178dc2fa)

### Additional context
My relevant config:
```
i18n.inputMethod = {
    enable = true;
    type = "fcitx5";
    fcitx5.waylandFrontend = true;
    fcitx5.addons = with pkgs; [
      fcitx5-rime
      fcitx5-pinyin-zhwiki
      kdePackages.fcitx5-with-addons
      kdePackages.fcitx5-chinese-addons
    ];
  };

fonts = {
    enableDefaultPackages = true;
    packages = with pkgs; [
      noto-fonts-cjk-sans
      noto-fonts-cjk-serif
      noto-fonts-color-emoji
      noto-fonts-monochrome-emoji
      noto-fonts-emoji-blob-bin
    ];
    fontconfig.defaultFonts = {
      monospace = [
        "Hack Nerd Font"
        "Noto Sans Mono CJK SC"
        "Noto Color Emoji"
      ];

      sansSerif = [
        "Noto Sans"
        "Noto Sans CJK SC"
        "Noto Color Emoji"
      ];

      serif = [
        "Noto Serif"
        "Noto Serif CJK SC"
        "Noto Color Emoji"
      ];
    };
  };
```

### Notify maintainers
@poscat0x04 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.


```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.46, NixOS, 24.11 (Vicuna), 24.11pre668759.8a3354191c0d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - channels(root): `"home-manager, nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/336989
