From: "sodiboo" <sodiboo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/niri: init module
Date: Tue, 15 Oct 2024 02:49:49 +0000
Message-ID: <348193.rc1800340676@nixpkgs.nixlore.dev>
In-Reply-To: <348193.rc1798418475@nixpkgs.nixlore.dev>
References: <348193@nixpkgs.nixlore.dev> <348193.rc1798418475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348193#discussion_r1800340676
X-GitHub-Login: sodiboo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/wayland/niri.nix b/nixos/modules/programs/wayland/niri.nix
> @@ -0,0 +1,73 @@
> [...]
> +
> +          # Recommended by upstream
> +          # https://github.com/YaLTeR/niri/wiki/Important-Software#portals
> +          gnome.gnome-keyring.enable = lib.mkDefault true;
> +        };
> +
> +        systemd = {
> +          packages = [ cfg.package ];

> With https://github.com/NixOS/nixpkgs/pull/348368, that line does actually do something, as explained above.

Okay, yeah. I can see that this isn't a noop now. Is it not still, at best, redundant with `environment.systemPackages`, though?
