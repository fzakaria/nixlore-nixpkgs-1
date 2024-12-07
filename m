From: "ob7" <ob7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xserver: warn about `services.xserver.autorun` needing multiple steps to take effect
Date: Sat, 07 Dec 2024 23:06:30 +0000
Message-ID: <362902.rc1874577623@nixpkgs.nixlore.dev>
In-Reply-To: <362902.rc1874564122@nixpkgs.nixlore.dev>
References: <362902@nixpkgs.nixlore.dev> <362902.rc1874564122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362902#discussion_r1874577623
X-GitHub-Login: ob7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/xserver.nix b/nixos/modules/services/x11/xserver.nix
> @@ -220,6 +220,11 @@ in
>          default = true;
>          description = ''
>            Whether to start the X server automatically.
> +
> +          ::: {.note}
> +          If false, `systemd.defaultUnit = lib.mkForce "multi-user.target";`
> +          may need to be set for this option to take effect.

In the past, ```services.xserver.autorun = false``` caused NixOS to boot into a TTY, not straight into the window manager.   To get a graphical desktop the user would have to run ```systemctl start display-mananger```, at which point whatever displayManager+windowManager was configured would start.

The option is used in order have a display-manager ready, but it doesn't run automatically.  This way NixOS boots into a TTY, and the display manager doesn't run until the user starts it.

Forcing ```services.displayManager.enable``` to false when ```services.xserver.enable``` is true causes ```nixos-rebuild``` to fail when evaluating ```lightdm``` or ```gdm```.  We still need a displayManager, we just don't want it running automatically.

Let me go back in time to find out which commit ```autorun = false``` stopped working and I'll report back.
