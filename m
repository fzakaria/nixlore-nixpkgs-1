From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/lemurs: init
Date: Fri, 02 May 2025 23:04:51 +0000
Message-ID: <329496.rc2072226264@nixpkgs.nixlore.dev>
In-Reply-To: <329496.rc2071045359@nixpkgs.nixlore.dev>
References: <329496@nixpkgs.nixlore.dev> <329496.rc2071045359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329496#discussion_r2072226264
X-GitHub-Login: Stunkymonkey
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

thanks @nullcubee for all the suggestions. added them all and added a note for the nixos-release.

sadly i do not use xorg anymore. Do you consider merging this and fixing it in the future? Because i do not know how currently.
