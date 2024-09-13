From: "griffi-gh" <griffi-gh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Blender lost Wayland support
Date: Fri, 13 Sep 2024 22:17:21 +0000
Message-ID: <341679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/341679
X-GitHub-Login: griffi-gh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
After one of the recent unstable updates, blender always falls back to x11.
This completely breaks workflow for me since i rely on touchpad gestures.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install `blender` or `blender-hip`
2. It always starts under Xwayland

### Expected behavior
Blender should start under Wayland if possible

### Screenshots
\-

### Additional context
It seemingly completely *lacks* wayland support and wont event start without Xorg display variable:
```
DISPLAY="" blender
GHOST: failed to initialize display for back-end(s): ['X11']
  'X11': unable to open a display!
GHOST: unable to initialize, exiting!
```

### Notify maintainers

@cillianderoiste 
@veprbl 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.10.8, NixOS, 24.11 (Vicuna), 24.11.20240906.574d1ea`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.25.0pre20240807_cfe66dbe`
 - nixpkgs: `/nix/store/5w3dp0m37794iffsbm9vd9f1xmmhda6i-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/341679
