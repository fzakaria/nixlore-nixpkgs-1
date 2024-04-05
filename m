From: "SIGSTACKFAULT" <SIGSTACKFAULT@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: FurMark
Date: Fri, 05 Apr 2024 07:47:30 +0000
Message-ID: <301760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/301760
X-GitHub-Login: SIGSTACKFAULT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

> FurMark 2 is the successor of the venerable FurMark 1 and is a very intensive GPU stress test on Windows and Linux platforms.

**Metadata**

* homepage URL: https://geeks3d.com/furmark/
* source URL: Proprietary
* license: Proprietary
* platforms: Windows, Linux

---

I don't know how to package a nix package but here's what i found getting it to run from the .zip download:

```nix
  programs.nix-ld = {
    enable = true;
    libraries = with pkgs; [
      xorg.libX11
      libGL
      libGLU
    ];
  };
  ```
causes it to launch and `./furmark --demo furmark-gl` works, but `./furmark --demo furmark-vk` crashes with SIGSEGV.

`steam-run ./furmark --demo furmark-vk` works so presumably it's a library issue of some sort but i don't know which.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/301760
