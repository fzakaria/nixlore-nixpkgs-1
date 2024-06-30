From: "adamdicarlo0" <adamdicarlo0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sway: integrate with systemd
Date: Sun, 30 Jun 2024 23:31:51 +0000
Message-ID: <323670.rc1660329945@nixpkgs.nixlore.dev>
In-Reply-To: <323670.patch.a89b885ae961@nixpkgs.nixlore.dev>
References: <323670@nixpkgs.nixlore.dev> <323670.patch.a89b885ae961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323670#discussion_r1660329945
X-GitHub-Login: adamdicarlo0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/wayland/sway.nix b/nixos/modules/programs/wayland/sway.nix
> @@ -123,12 +123,23 @@ in
>              # Import the most important environment variables into the D-Bus and systemd
>              # user environments (e.g. required for screen sharing and Pinentry prompts):
>              exec dbus-update-activation-environment --systemd DISPLAY WAYLAND_DISPLAY SWAYSOCK XDG_CURRENT_DESKTOP

this line passes `--systemd`, described as "Also update the 'systemd --user' environment if possible."

So I'm wondering, is the `systemctl --user import-environment` line necessary?

And, a bit off-topic, shouldn't the `exec dbus-update-activation-environment ...` line be an `exec_always`?

(When I rebuild my home-manager config, certain services I have that need WAYLAND_DISPLAY seem to be unable to restart, and I've found--after noticing this PR, thanks!--that manually running `systemctl --user import-environment DISPLAY WAYLAND_DISPLAY SWAYSOCK;` then enables the services to restart successfully.)
