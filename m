From: "kai-tub" <kai-tub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/uwsm: init
Date: Mon, 19 Aug 2024 14:38:22 +0000
Message-ID: <335625.rc1721901671@nixpkgs.nixlore.dev>
In-Reply-To: <335625.patch.93343775bd2c@nixpkgs.nixlore.dev>
References: <335625@nixpkgs.nixlore.dev> <335625.patch.93343775bd2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335625#discussion_r1721901671
X-GitHub-Login: kai-tub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/wayland/uwsm.nix b/nixos/modules/programs/wayland/uwsm.nix
> @@ -0,0 +1,124 @@
> [...]
> +    environment.systemPackages = [ cfg.package ];
> +    systemd.packages = [ cfg.package ];
> +    environment.pathsToLink = [ "/share/uwsm" ];
> +
> +    services.graphical-desktop.enable = true;
> +
> +    # UWSM recommends dbus broker for better compatibility
> +    services.dbus.implementation = "broker";

Could this become an individual option?
In my opinion, it is confusing if this module changes options for other services internally without any mentions in the docs.
Especially since it would probably _still work_ for most use cases with the `dbus` implementation.
But it could still be `broker` by default if `uwsm` is enabled.
Or maybe we could define it with `lib.mkDefault` ?
