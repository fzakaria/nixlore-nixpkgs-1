From: "laalsaas" <laalsaas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sway: integrate with systemd
Date: Wed, 03 Jul 2024 07:22:17 +0000
Message-ID: <323670.rc1663656847@nixpkgs.nixlore.dev>
In-Reply-To: <323670.rc1660329945@nixpkgs.nixlore.dev>
References: <323670@nixpkgs.nixlore.dev> <323670.rc1660329945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323670#discussion_r1663656847
X-GitHub-Login: laalsaas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/wayland/sway.nix b/nixos/modules/programs/wayland/sway.nix
> @@ -123,12 +123,23 @@ in
>              # Import the most important environment variables into the D-Bus and systemd
>              # user environments (e.g. required for screen sharing and Pinentry prompts):
>              exec dbus-update-activation-environment --systemd DISPLAY WAYLAND_DISPLAY SWAYSOCK XDG_CURRENT_DESKTOP

> (When I rebuild my home-manager config, certain services I have that need WAYLAND_DISPLAY seem to be unable to restart, and I've found--after noticing this PR, thanks!--that manually running systemctl --user import-environment DISPLAY WAYLAND_DISPLAY SWAYSOCK; then enables the services to restart successfully.)

Doesn't this indicate that it's still necessary to run `systemctl --user import-environment`? It says "if possible" but who knows what "possible" means.
