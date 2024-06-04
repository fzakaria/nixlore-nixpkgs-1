From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/{hyprland, wayland-common}: disable wlr portal for hyprland, enable xdg autostart for all wayland compositors
Date: Tue, 04 Jun 2024 08:51:05 +0000
Message-ID: <315827.rc1625623249@nixpkgs.nixlore.dev>
In-Reply-To: <315827.rc1624190565@nixpkgs.nixlore.dev>
References: <315827@nixpkgs.nixlore.dev> <315827.rc1624190565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315827#discussion_r1625623249
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/wayland/wayland-session.nix b/nixos/modules/programs/wayland/wayland-session.nix
> @@ -11,8 +16,12 @@
> [...]
>    };
>  
> -  xdg.portal.wlr.enable = lib.mkDefault true;
> +  xdg.portal.wlr.enable = enableWlrPortal;
> +
> +  # Window manager only sessions (unlike DEs) don't handle XDG
> +  # autostart files, so force them to run the service
> +  services.xserver.desktopManager.runXdgAutostartIfNone = lib.mkDefault true;

It in its own commit. I can be skipped easily.
