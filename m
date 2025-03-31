From: "ixxie" <ixxie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: google-fonts: breaks use of Noto Color Emoji in multiple applications
Date: Mon, 31 Mar 2025 21:16:27 +0000
Message-ID: <395019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/395019
X-GitHub-Login: ixxie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

When adding `google-fonts` to `fonts.packages` and configuring `Noto Color Emoji` as the default font, emojis will partially fail to render.

Partially means:
- Only some emojis don't render: others show just fine
- The emojis show as blanks, not as tofu characters
- The failure affects only certain applications and not others

For example, on my system (NixOS, Gnome desktop) I get failures in Ghostty, Alacritty, Kitty and LibreOffice but no failures in Firefox and Element.

### Steps to reproduce

Install `google-fonts` to `fonts.packages` and configure 

```
  fonts.packages = with pkgs; [
    google-fonts
  ];
  stylix = {
    enable = true;
    base16Scheme = "${pkgs.base16-schemes}/share/themes/unikitty-dark.yaml";
    fonts = {
      emoji = {
        package = pkgs.noto-fonts-color-emoji;
        name = "Noto Color Emoji";
      };
    };
  };
```

### Expected behaviour

Emojis render in all applications

### Screenshots

![Image](https://github.com/user-attachments/assets/bc97dcc8-5913-4fd8-acfb-c6526046378d)
![Image](https://github.com/user-attachments/assets/68fc4064-8fb2-4364-a156-00fc0e6cc75a)

### Additional context


I understand Stylix is a third-party library, and [I raised an issue on their repo](https://github.com/danth/stylix/issues/1000), but the maintainers point out that they merely propagate the fonts to the applications. Unfortunately, I didn't have the time to narrow down the underlying settings causing the issue.

Notably, I believe the following are directly related to this and likely stem from the same root issue:
- https://github.com/NixOS/nixpkgs/issues/327846
- https://github.com/NixOS/nixpkgs/issues/225541

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.13.7, NixOS, 25.05 (Warbler), 25.05.20250330.52faf48`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.26.3`
 - nixpkgs: `/nix/store/9qd2bi98nh9yd4axm9zr16zln01w62q3-source`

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
GitHub: https://github.com/NixOS/nixpkgs/issues/395019
