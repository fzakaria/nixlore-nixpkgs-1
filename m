From: "sodiboo" <sodiboo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/niri: init module
Date: Sat, 19 Oct 2024 22:01:29 +0000
Message-ID: <348193.rc1807487741@nixpkgs.nixlore.dev>
In-Reply-To: <348193.rc1807105579@nixpkgs.nixlore.dev>
References: <348193@nixpkgs.nixlore.dev> <348193.rc1807105579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348193#discussion_r1807487741
X-GitHub-Login: sodiboo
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

> it makes sure that any additional logic that gets added to the nixos systemd stuff, will also take niri into account

yeah ok, fair enough. i agree that this is probably more correct.

> This is also fairly common with modules from what I've seen

checks out. from a glance, the first few results using this are a close split between "isn't actually installed in `environment.systemPackages`, but adds the service using `systemd.packages`" (e.g. [stratis](https://github.com/NixOS/nixpkgs/blob/bd95a9ab27e843d42e6bc6b6bebf5587b460b6e8/nixos/modules/tasks/stratis.nix#L12-L13)) and "present in both" (e.g. [gpaste](https://github.com/NixOS/nixpkgs/blob/bd95a9ab27e843d42e6bc6b6bebf5587b460b6e8/nixos/modules/programs/gpaste.nix#L21-L23))

---

acceptable.
