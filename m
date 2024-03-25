From: "ithinuel" <ithinuel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_`TCLLIBPATH`_does_not_get_passed_to_git=E2=80=99s_gui_tools?= =?utf-8?q?_(gitk_&_git-gui).?=
Date: Mon, 25 Mar 2024 02:09:45 +0000
Message-ID: <296232.c2017085479@nixpkgs.nixlore.dev>
In-Reply-To: <296232@nixpkgs.nixlore.dev>
References: <296232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/296232#issuecomment-2017085479
X-GitHub-Login: ithinuel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> i think handling theming should be done by home-manager, not nixpkgs itself.

I’m not sure that this being a library really matters here, but

- [`theme-vertex`](https://github.com/NixOS/nixpkgs/blob/nixos-23.11/pkgs/data/themes/vertex/default.nix#L32)
- [`theme-obsidian2`](https://github.com/NixOS/nixpkgs/blob/nixos-23.11/pkgs/data/themes/obsidian2/default.nix#L42)
- [`xfwm4-themes`](https://github.com/NixOS/nixpkgs/blob/nixos-23.11/pkgs/desktops/xfce/art/xfwm4-themes/default.nix#L18)

just to name a few. A search for [`theme`](https://search.nixos.org/packages?channel=23.11&from=0&size=50&sort=relevance&type=packages&query=theme) can give you a more exhaustive view. So themes being available as nixpkgs is a thing.

The selection of the theme itself is done by the user setting the `*TkTheme:` value in `~/.Xresources`.
But for this to work, the relevant library needs to be in `TCLLIBPATH`/discoverable by the executables.

I’m fine with the override solution, however it’s triggering the rebuild of loads of packages that should be rebuilt. So I believe `wish` should be moved to a different package from `tk` so that the former can be rebuilt/overriden without requirement all dependencies of `tk` to be rebuilt too.
