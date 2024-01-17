From: "erikdubois" <erikdubois@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: chadwm
Date: Wed, 17 Jan 2024 17:01:57 +0000
Message-ID: <281587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/281587
X-GitHub-Login: erikdubois
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:

{ config, pkgs, ... }:

{
  #services.xserver.displayManager.defaultSession = "none+dwm";
  services.xserver.windowManager.dwm.enable = true;
  nixpkgs.overlays = [
    (final: prev: {
      dwm = prev.dwm.overrideAttrs (old: { src = /home/erik/.config/arco-chadwm/chadwm ;});
    })
  ];
}

### Build log

How to log?
Here is an image
![image](https://github.com/NixOS/nixpkgs/assets/10594806/45dec3b6-fffa-4be2-a04c-79b73aaa82d4)


### Additional context

Add any other context about the problem here.

Arch Linux has a file called Imlib2.h
Nixos does not have that file

referring to this file will break the build
https://github.com/erikdubois/nixos-configurations/blob/b3cbdfeb169f7e1ccee9f093afff56e7a57c1c70/dotfiles/.config/arco-chadwm/chadwm/drw.c#L7

### Notify maintainers

I think the maintainer is empty
https://github.com/NixOS/nixpkgs/blob/nixos-23.05/pkgs/development/libraries/imlib2/default.nix#L76

### Metadata

![image](https://github.com/NixOS/nixpkgs/assets/10594806/66da6efc-d7e3-421d-9a64-aa7a2b9e040c)

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/281587
