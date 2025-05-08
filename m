From: "VTimofeenko" <VTimofeenko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xremap: init module
Date: Thu, 08 May 2025 17:59:07 +0000
Message-ID: <405306.c2863846253@nixpkgs.nixlore.dev>
In-Reply-To: <405306@nixpkgs.nixlore.dev>
References: <405306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405306#issuecomment-2863846253
X-GitHub-Login: VTimofeenko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# When PR will be ready for review/merge

- [X] Add base NixOS module options: enable/disable, ability to specify a package and xremap settings
- [X] Add a basic test that checks xremap behavior with no features enabled
- [ ] Add option to specify the features of xremap (i.e. ability to select one and only one of `[gnome kde wlroots hyprland x11]`
- [ ] For features that cannot be run as a system-wide service (at least KDE, based on experiments -- also gnome and wlroots. Maybe hyprland.): either design a user-mode service similar to [user-service.nix](https://github.com/xremap/nix-flake/blob/master/modules/user-service.nix) or tell the user how to create the service and raise a warning. Or find some other mechanism.
- [ ] `x11`: revisit the upstream recommendation to add `xhost +SI:localuser:root`; check for similar entries in nixpkgs codebase
- [ ] Implement options to pass command line flags to the service (`extraArgs`)
- [ ] Review issues in the [flake repo](https://github.com/xremap/nix-flake/issues) to make sure I didn't miss anything
- [ ] Add configuration example

# Stretch goals
- [ ] Additional systemd hardening
- [ ] Tests for as many options permutations as feasible
