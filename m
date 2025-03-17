From: "Brisingr05" <Brisingr05@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xdg-desktop-portal: Update 1.20.0 breaks screensharing
Date: Mon, 17 Mar 2025 11:04:06 +0000
Message-ID: <390558.c2729083680@nixpkgs.nixlore.dev>
In-Reply-To: <390558@nixpkgs.nixlore.dev>
References: <390558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/390558#issuecomment-2729083680
X-GitHub-Login: Brisingr05
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm unable to reproduce on my system. I've tested niri from the main branch* and from `nixos-unstable`. Screencasting worked with x-d-p 1.20.0 in both cases. Couple of suggestions:
- Enable niri in your NixOS config using `programs.niri.enable = true;`. This should enable screensharing OOTB. Alternatively, see what the [niri module](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/nixos/modules/programs/wayland/niri.nix) does and implement the necessary changes in your config. Do check the [generic Wayland session module](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/nixos/modules/programs/wayland/wayland-session.nix) as well.
- Remove `xdg.portal.wlr.enable = true;`. [The wl-roots portal isn't used by niri](https://github.com/YaLTeR/niri/blob/main/resources/niri-portals.conf) and is explicitly [disabled](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/nixos/modules/programs/wayland/niri.nix#L45) by the NixOS module.
- Remove `xdg.portal.config.common.default = "*";`. Upstream provides a portal config which gets used by enabling the NixOS module.

*Builds are currently failing due to freedesktop migration.

> Wait, is the GNOME portal _supposed_ to work on Niri? I would not generally expect it to.

Yes. [Upstream recommends](https://github.com/YaLTeR/niri/wiki/Important-Software#portals) it for screencasting support.
