From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/{hyprland, wayland-common}: disable wlr portal for hyprland, enable xdg autostart for all wayland compositors
Date: Mon, 03 Jun 2024 13:44:35 +0000
Message-ID: <315827.rc1624489377@nixpkgs.nixlore.dev>
In-Reply-To: <315827.rc1624190565@nixpkgs.nixlore.dev>
References: <315827@nixpkgs.nixlore.dev> <315827.rc1624190565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315827#discussion_r1624489377
X-GitHub-Login: JohnRTitor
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

I am not sure which problems could be caused by this. To detect regressions, we can let this cook in unstable for a while before backporting this.

We can always do a partial backport of this PR.
