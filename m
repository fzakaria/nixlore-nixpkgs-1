From: "nikita-talalai" <nikita-talalai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: hyprpicker-debug is missing debug sections
Date: Sun, 10 Mar 2024 21:55:58 +0000
Message-ID: <294839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/294839
X-GitHub-Login: nikita-talalai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
According to [this file](https://github.com/NixOS/nixpkgs/blob/nixos-23.11/pkgs/applications/window-managers/hyprwm/hyprpicker/default.nix) package has debug option, but it seems to do nothing with the resulting executable.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Create dev shell with hyprpicker (with debug option set true)
`nix develop --impure --expr "with import <nixpkgs> {}; pkgs.mkShell { packages = [ (hyprpicker.override { debug = true; }) ]; }"`
2. Inspect the executable with readelf
`readelf -SW $(which hyprpicker)`

### Expected behavior
The executable has debug sections

### Additional context
In my case Hyprpicker crashed due to a segmentation fault. Rebuilding with debug symbols allowed me to identify the culprit: an empty XCURSOR_THEME environment variable.

### Notify maintainers
@fufexan

### Metadata
The result of `nix-shell -p nix-info --run "nix-info -m"`:
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.79, NixOS, 23.11 (Tapir), 23.11.20240301.79baff8`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/etc/nix/path/nixpkgs`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/294839
