From: "GoldsteinE" <GoldsteinE@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: noto-fonts-color-emoji: TTF file is broken / incompatible with some apps
Date: Mon, 07 Apr 2025 10:43:14 +0000
Message-ID: <396793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/396793
X-GitHub-Login: GoldsteinE
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

In the installed `/nix/store/zq3ggqhmr4hih0425jqc0k6rpx755rmy-noto-fonts-color-emoji-2.047/share/fonts/noto/NotoColorEmoji.ttf` file, all the emojis appear blank for some applications, as can be seen in some kind of font explorer program, e.g. font-manager.

They also do not appear in at least some applications, e.g. Librewolf. This is similar to #395019, but distinct: I don’t have `google-fonts` installed.

### Steps to reproduce

Not sure what the minimal config reproducing the problem is, but one way to see that something is weird is using ImageMagick:
```console
$ nix build nixpkgs#noto-fonts-color-emoji
$ display result/share/fonts/noto/NotoColorEmoji.ttf
display: unable to read font `/tmp/magick-sdD0QbXi0dy_ti8Z1qj5Ck-T4yqsIocY' @ error/annotate.c/RenderFreetype/1745.
```
### Expected behaviour

Font file works well with various applications.

### Screenshots

A large and empty screenshot
![Image](https://github.com/user-attachments/assets/2cd065b0-5fe6-4ab7-8857-786a851dac42)

### System metadata
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.14.0, NixOS, 25.05 (Warbler), 25.05.20250402.2c8d3f4`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.92.1-pre20250317-d8db150
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux, x86_64-v4-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/goldstein/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/goldstein/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/goldstein/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/goldstein/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/lis2fpw9mp14iwg9zmlkz1pwpjjylcsa-lix-2.92.1-pre20250317-d8db150/share`
 - nixpkgs: `/nix/store/fwhfa9pbx8vdi8nd5pcys665baz6xdxf-source`
```
### Notify maintainers

@Mathnerd314 @sternenseemann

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
GitHub: https://github.com/NixOS/nixpkgs/issues/396793
