From: "nullcubee" <nullcubee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/lemurs: init
Date: Fri, 02 May 2025 03:19:42 +0000
Message-ID: <329496.rc2071045359@nixpkgs.nixlore.dev>
In-Reply-To: <329496.patch.4779750bba10@nixpkgs.nixlore.dev>
References: <329496@nixpkgs.nixlore.dev> <329496.patch.4779750bba10@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329496#discussion_r2071045359
X-GitHub-Login: nullcubee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/display-managers/lemurs.nix b/nixos/modules/services/display-managers/lemurs.nix
> @@ -0,0 +1,108 @@
> [...]
> +          let
> +            sessionData = config.services.displayManager.sessionData.desktops;
> +          in
> +          {
> +            tty = lib.mkDefault cfg.vt;
> +            system_shell = lib.mkDefault "${pkgs.bash}/bin/bash";
> +            xsessions_path = lib.mkDefault "${sessionData}/share/xsessions";
> +            wayland_sessions_path = lib.mkDefault "${sessionData}/share/wayland-sessions";

These need to be in their own sections, see: [config.toml](https://github.com/coastalwhite/lemurs/blob/90472604acb5262253082504990e5de2032421e7/extra/config.toml#L322-L355). 

The following settings must also additionally be set in order for X11 to function:

```suggestion
            initial_path = lib.mkDefault "/run/current-system/sw/bin";
            x11 = {
              xauth_path = lib.mkDefault "${pkgs.xorg.xauth}/bin/xauth";
              xserver_path = lib.mkDefault "${pkgs.xorg.xorgserver}/bin/X";
              xsessions_path = lib.mkDefault "${sessionData}/share/xsessions";
              xsetup_path = lib.mkDefault "${config.services.displayManager.sessionData.wrapper}";
            };
            wayland.wayland_sessions_path = lib.mkDefault "${sessionData}/share/wayland-sessions";
```

I'm not sure what to do with [xsetup.sh](https://github.com/coastalwhite/lemurs/blob/90472604acb5262253082504990e5de2032421e7/extra/xsetup.sh), using `displayManager.sessionData.wrapper` does appear to technically work and boot, but keyboard/mouse inputs don't seem to be working when I run my tests interactively, so I suspect that we might need to figure out a different solution.

Additionally is `initial_path` set correctly? I tried to figure out if there's a way to get what NixOS uses internally for the path variable, but I couldn't find much. The closest I could find was [`system.path`](https://github.com/NixOS/nixpkgs/blob/91bf6dffa21c7709607c9fdbf9a6acb44e7a0a5d/nixos/modules/config/system-path.nix#L175), but I'm not sure if that would be better here or not.
