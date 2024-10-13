From: "sodiboo" <sodiboo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/niri: init module
Date: Sun, 13 Oct 2024 15:44:35 +0000
Message-ID: <348193.rc1798418475@nixpkgs.nixlore.dev>
In-Reply-To: <348193.patch.942b12cabae1@nixpkgs.nixlore.dev>
References: <348193@nixpkgs.nixlore.dev> <348193.patch.942b12cabae1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348193#discussion_r1798418475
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

This option doesn't register the systemd units from niri. [It will symlink things to `/etc/systemd/{user-generators,system-generators,system-shutdown}`](https://github.com/NixOS/nixpkgs/blob/5633bcff0c6162b9e4b5f1264264611e950c8ec7/nixos/modules/system/boot/systemd.nix#L571-L573) based on corresponding directories from [`$out/lib/systemd`](https://github.com/NixOS/nixpkgs/blob/5633bcff0c6162b9e4b5f1264264611e950c8ec7/nixos/modules/system/boot/systemd.nix#L521-L521). This functionality isn't relevant to niri, nor does the niri package even contain `$out/lib/systemd`. (so setting it here does exactly nothing)

The units are already symlinked by adding them to `environment.systemPackages`, because [`environment.pathsToLink` contains `/share/systemd`](https://github.com/NixOS/nixpkgs/blob/4fc86edad434431a26f946e279eac3c4aeed2f70/nixos/modules/config/system-path.nix#L158)

```suggestion
```

and yeah, this option is somewhat misleadingly named.
