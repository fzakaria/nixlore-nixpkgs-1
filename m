From: "kai-tub" <kai-tub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/uwsm: init
Date: Sun, 18 Aug 2024 15:30:08 +0000
Message-ID: <335625.rc1721003633@nixpkgs.nixlore.dev>
In-Reply-To: <335625.patch.93343775bd2c@nixpkgs.nixlore.dev>
References: <335625@nixpkgs.nixlore.dev> <335625.patch.93343775bd2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335625#discussion_r1721003633
X-GitHub-Login: kai-tub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/wayland/uwsm.nix b/nixos/modules/programs/wayland/uwsm.nix
> @@ -0,0 +1,117 @@
> [...]
> +                type = lib.types.str;
> +                description = "The comment field of the desktop entry file.";
> +                example = "An intelligent dynamic tiling Wayland compositor managed by UWSM.";
> +              };
> +              compositorBinPath = lib.mkOption {
> +                type = lib.types.path;
> +                description = ''
> +                  The wayland-compositor binary path that will be called by UWSM.

Here, I would maybe provide a pointer as to why we are using `/run/current-system/sw/bin` instead of `lib.getExe pkgs.Hyprland` for example.
But I don't know if this would be even more confusing or not.
I am just worried that there would be a weird corner case where somebody uses `lib.getExe pkgs.Wayfire` or similar and have weird issues because of missing plugins.
