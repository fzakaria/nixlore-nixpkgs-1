From: "virtualfuzz" <virtualfuzz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: xdg-mime can't set default because qtpaths is not found
Date: Thu, 29 Aug 2024 20:46:28 +0000
Message-ID: <338263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/338263
X-GitHub-Login: virtualfuzz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When I try to set a default application using xdg-mime I get:
```console
~ $ xdg-mime default appflowy.desktop x-scheme-handler/appflowy-flutter 
/run/current-system/sw/bin/xdg-mime: line 863: qtpaths: command not found
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. Try to set a default app using xdg-mime (`xdg-mime default desktopentry thing`)
2. See that it fails with qtpaths: command not found

### Expected behavior
I expected it to set the URL scheme to appflowy

### Additional context
I also tried it with different apps (`xdg-mime default io.github.zen_browser.zen.desktop text/html`) and it still doesn't work.

It seems to still set the application in .config/mimeapps.list though.

### Notify maintainers

@edolstra

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
~ $ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.47-xanmod1, NixOS, 24.11 (Vicuna), 24.11.20240828.71e91c4`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - nixpkgs: `/nix/store/887hpp8a2i99n9jjwcvz6qkhhhqsvzkg-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/338263
