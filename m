From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/niri: init module
Date: Sun, 13 Oct 2024 22:31:53 +0000
Message-ID: <348193.rc1798605396@nixpkgs.nixlore.dev>
In-Reply-To: <348193.rc1798418475@nixpkgs.nixlore.dev>
References: <348193@nixpkgs.nixlore.dev> <348193.rc1798418475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348193#discussion_r1798605396
X-GitHub-Login: r-vdp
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

That's not actually the full truth. User units from packages in `systemd.packages` do get included, see [here](https://github.com/NixOS/nixpkgs/blob/ae891b2c0934b8b0b75a31798b29001ad5af529d/nixos/modules/system/boot/systemd/user.nix#L176) and [here](https://github.com/NixOS/nixpkgs/blob/ae891b2c0934b8b0b75a31798b29001ad5af529d/nixos/lib/systemd-lib.nix#L300).

The fact that the niri package does not contain `$out/lib/systemd` is a mistake, we should always put them in `lib/systemd` and we have a setup hook to move them to `share/systemd` and symlink them, see [here](https://nixos.org/manual/nixpkgs/unstable/#move-systemd-user-units.sh).

Let's rectify that part: https://github.com/NixOS/nixpkgs/pull/348368
