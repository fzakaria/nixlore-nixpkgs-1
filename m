From: "DOD-101" <DOD-101@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: webkitgtk_4_1: incorrect rendering
Date: Sun, 22 Dec 2024 13:53:22 +0000
Message-ID: <367378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/367378
X-GitHub-Login: DOD-101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

When using `webkitgtk_4_1` rendering seems to be broken in some way:

![image](https://github.com/user-attachments/assets/cadf84c1-7b10-41ed-a8d1-18d5554f75b1)
(webview on the left and Firefox on the right)

This applies to a number of different things, from fonts being the wrong size to the checkboxes not even appearing in the webview.

I first encountered this in some rust code, but have been able to reproduce the same result in python.

## Steps To Reproduce

Steps to reproduce the behavior:

1. Create the following script:
```py
import webview

webview.create_window("Hello world", "http://localhost:2323/")
webview.start()
```
2. Load anything on localhost.

3. Make sure you have the required dependencies (some of these might not be needed):
`nix-shell --command zsh -p gtk3 python312Packages.pygobject3 python312Packages.pywebview python312 python312Packages.typing-extensions  webkitgtk_4_1`

4. Run `python main.py`

## Expected behavior

The result in webview should be rendered properly, similar to how firefox displays it. This is what happens on other distros, which is why I think the issue might have to do with nix/NixOS.

## Screenshots

## Additional context

I have encountered this issue on both my nix machines and not any other machines.

I don't have this issue on Arch Linux, and I also know this doesn't happen on Fedora.

Also see this post on the NixOS discourse: https://discourse.nixos.org/t/tauri-dev-build-not-rendering-correct/57136

If you want a more fleshed out example, you can try out either creating a fresh [tauri](https://tauri.app/) project and seeing what the demo pages looks like in comparison to what it should or try running [igneous-md](https://github.com/DOD-101/igneous-md).

## Metadata
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.63, NixOS, 25.05 (Warbler), 25.05.20241209.a73246e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.10`
 - nixpkgs: `/nix/store/yw6kg4rb9v8s3ypjbpspig5r81m4lr5s-source`
```
## Notify maintainers

@NixOS/gnome, @dasj19, @bobby285271

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/367378
