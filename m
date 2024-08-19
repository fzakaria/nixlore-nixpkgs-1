From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/uwsm: init
Date: Mon, 19 Aug 2024 16:12:08 +0000
Message-ID: <335625.rc1722039217@nixpkgs.nixlore.dev>
In-Reply-To: <335625.rc1721901671@nixpkgs.nixlore.dev>
References: <335625@nixpkgs.nixlore.dev> <335625.rc1721901671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335625#discussion_r1722039217
X-GitHub-Login: JohnRTitor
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

I guess I can mention it in the option description, having another option seems redundant, and people can just do 

```nix
services.dbus.implementation = lib.mkForce "dbus";
```
