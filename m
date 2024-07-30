From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/xkb: extract from xserver
Date: Tue, 30 Jul 2024 14:57:12 +0000
Message-ID: <308475.rc1697119558@nixpkgs.nixlore.dev>
In-Reply-To: <308475.rc1685751961@nixpkgs.nixlore.dev>
References: <308475@nixpkgs.nixlore.dev> <308475.rc1685751961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308475#discussion_r1697119558
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/graphical-desktop.nix b/nixos/modules/services/misc/graphical-desktop.nix
> @@ -20,14 +19,16 @@ in
>  
>      environment = {
>        # localectl looks into 00-keyboard.conf
> -      etc."X11/xorg.conf.d/00-keyboard.conf".text = ''
> +      etc."X11/xorg.conf.d/00-keyboard.conf".text = let

graphical desktop is meant to be used by xserver and wayland and as long as you have any displayManager enabled, you should already get it. Otherwise most wayland DE users should have seen regressions since it was introduced.
