From: "CharlesHD" <CharlesHD@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: stumpwm broken since SBCL 2.4.6 -> 2.4.7
Date: Tue, 20 Aug 2024 08:53:30 +0000
Message-ID: <336025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/336025
X-GitHub-Login: CharlesHD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The error is already reported on stumpwm : https://github.com/stumpwm/stumpwm/issues/1201
Updating to SBCL 2.4.7 broke stumpwm. More precisely it is the X11 client that broke (https://github.com/sharplispers/clx ).
In nixpkgs this package is still fixed at clx-20230618-git, which does not include the fix for SBCL 2.4.7.

I think nixpkgs is following quicklisp, because it is the available version in quicklisp also.

Maybe there is some way to configure stumpwm to works on Nixos+sbcl 2.4.7 while a new quicklisp release is available ?

### Steps To Reproduce
Steps to reproduce the behavior:
1. set `services.xserver.windowManager.stumpwm.enable = true;` in your configuration.nix
2. assess that you can't launch stumpwm in a terminal running `stumpwm` result in the mentionned error.

### Expected behavior
stumpwm works

### Notify maintainers
Maybe @Uthar or @lukego

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/336025
