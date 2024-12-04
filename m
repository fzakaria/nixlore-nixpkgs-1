From: "stanleyj-edsn" <stanleyj-edsn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: 24.11: windowManager.exwm option broken
Date: Wed, 04 Dec 2024 09:10:09 +0000
Message-ID: <361706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/361706
X-GitHub-Login: stanleyj-edsn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

  services.xserver.windowManager.exwm.enable = true;
in configuration.nix does not compile:

       error: 'emacsWithPackages' has been renamed to/replaced by 'emacs.pkgs.withPackages'

See also:

https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/x11/window-managers/exwm.nix
- it explicitly mentions: `pkgs.emacsWithPackages`
- it still has the option  `enableDefaultConfig` which is deprecated upstream

## Steps To Reproduce

in configuration.nix, add:

  `services.xserver.windowManager.exwm.enable = true;`

and rebuild 

## Expected behavior

The option   services.xserver.windowManager.exwm.enable = true;
should not result in an error when rebuilding the system config


## Additional context

enableDefaultConfig issue was already reported but overlooked:
https://github.com/NixOS/nixpkgs/issues/319541

## Notify maintainers

@adisbladis  ?


---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/361706
