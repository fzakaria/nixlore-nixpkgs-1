From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cinnamon: gpaste-reloaded applet not working
Date: Fri, 22 Dec 2023 10:52:26 +0000
Message-ID: <276028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/276028
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
gpaste applet is not working in cinnamon, even with `programs.gpaste.enable = true;` set

### Steps To Reproduce
Steps to reproduce the behavior:
1. Enable cinnamon, install gpaste reloaded applet
2. Enable gpaste: programs.gpaste.enable = true;
3. Reboot, add gpaste applet

### Expected behavior
GPaste applet works as expected

### Screenshots
![screenshot gpaste missing](https://github.com/NixOS/nixpkgs/assets/7735145/f527b28d-1298-4952-94a1-dfc634581e2c)

### Additional context
I added debug logging and the error is `Error: Requiring GPaste, version none: Typelib file for namespace 'GPaste' (any version) not found`
Adding `    services.xserver.desktopManager.cinnamon.sessionPath = [ pkgs.gnome.gpaste ];` did not fix the issue

I think something needs to be added to programs/gpaste.nix to allow gpaste to work under cinnamon

### Notify maintainers
@bobby285271

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.68, NixOS, 24.05 (Uakari), 24.05.20231221.e78adfb`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/nix/store/drrjh9wcwlrk2l8zgxsiybrlh39285xc-source`

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/276028
