From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: famistudio: window scales improperly via wayland on Gnome
Date: Tue, 24 Sep 2024 16:50:18 +0000
Message-ID: <344248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/344248
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When opening FamiStudio via Gnome 46, the application is cropped strangely to the bottom left of the screen. 
![image](https://github.com/user-attachments/assets/aab68511-365a-4a18-8da0-634aa79e6be0)
The cursor is also desynced from where it should be. 

This doesn't occur when running via Gnome on Xorg, or running the application via Cage. On KDE Plasma, it seems to automatically run via XWayland. (This was tested by @max06)

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install FamiStudio via nixos-unstable (the package is currently broken on stable
2. Run it within Gnome 46. It doesn't seem to appear in the application list for me, so I run it via running the command `FamiStudio` in the terminal. 
3. Observe the broken behavior

### Expected behavior
The app would run properly. In this case, I think forcing it to use XWayland would be ideal.

### Notify maintainers

@OPNA2608 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
~ ❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.11.0, NixOS, 24.05 (Uakari), 24.05.20240922.23cbb25`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.7`
 - nixpkgs: `/nix/store/rqicl40jqw5d93l43s1xq0bm6yy0gpx4-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/344248
