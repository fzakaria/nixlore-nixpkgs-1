From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/niri: init module
Date: Sat, 19 Oct 2024 20:54:09 +0000
Message-ID: <348193.rc1807475844@nixpkgs.nixlore.dev>
In-Reply-To: <348193.rc1807105579@nixpkgs.nixlore.dev>
References: <348193@nixpkgs.nixlore.dev> <348193.rc1807105579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348193#discussion_r1807475844
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/wayland/niri.nix b/nixos/modules/programs/wayland/niri.nix
> @@ -0,0 +1,90 @@
> [...]
> +          displayManager.sessionPackages = [ cfg.package ];
> +
> +          # Recommended by upstream
> +          # https://github.com/YaLTeR/niri/wiki/Important-Software#portals
> +          gnome.gnome-keyring.enable = lib.mkDefault true;
> +        };
> +
> +        systemd.packages = [ cfg.package ];

> It looks more complete like this and it makes sure that any additional logic that gets added to the nixos systemd stuff, will also take niri into account

This is also fairly common with modules from what I've seen
