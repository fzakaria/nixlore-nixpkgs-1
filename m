From: "sodiboo" <sodiboo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/niri: init module
Date: Tue, 15 Oct 2024 02:49:01 +0000
Message-ID: <348193.rc1800340296@nixpkgs.nixlore.dev>
In-Reply-To: <348193.rc1798418475@nixpkgs.nixlore.dev>
References: <348193@nixpkgs.nixlore.dev> <348193.rc1798418475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348193#discussion_r1800340296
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

> Yeah, and those user units come from `systemd.packages`.

Oh, i see, i'd missed [this parameter](https://github.com/NixOS/nixpkgs/blob/ae891b2c0934b8b0b75a31798b29001ad5af529d/nixos/lib/systemd-lib.nix#L249C88-L249C111). Searching for where option values are used across nixpkgs is kinda difficult, so i've been under the mistaken impression that [this](https://github.com/NixOS/nixpkgs/blob/5633bcff0c6162b9e4b5f1264264611e950c8ec7/nixos/modules/system/boot/systemd.nix#L515) is the *only* place `systemd.packages` is ever referenced.
