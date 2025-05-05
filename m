From: "nullcubee" <nullcubee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/lemurs: init
Date: Mon, 05 May 2025 20:47:16 +0000
Message-ID: <329496.rc2074164525@nixpkgs.nixlore.dev>
In-Reply-To: <329496.rc2071045359@nixpkgs.nixlore.dev>
References: <329496@nixpkgs.nixlore.dev> <329496.rc2071045359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329496#discussion_r2074164525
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

After looking at the wrapper and `xsetup.sh` a little more closely, I think they do a lot of the same stuff? So I'm not sure why this isn't working in the VM tests. I'm going to try and test it manually on my computer in a bit here and see if that works.

If it doesn't work, I wouldn't really want to merge this until we can figure out what we're missing to get xorg to work, since that's a pretty important part of a display manager.
