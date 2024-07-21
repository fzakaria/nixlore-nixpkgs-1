From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/xkb: extract from xserver
Date: Sun, 21 Jul 2024 17:26:42 +0000
Message-ID: <308475.rc1685781991@nixpkgs.nixlore.dev>
In-Reply-To: <308475.patch.c49c997fa6bb@nixpkgs.nixlore.dev>
References: <308475@nixpkgs.nixlore.dev> <308475.patch.c49c997fa6bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308475#discussion_r1685781991
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/graphical-desktop.nix b/nixos/modules/services/misc/graphical-desktop.nix
> @@ -43,7 +43,9 @@ in
>  
>      programs.gnupg.agent.pinentryPackage = lib.mkOverride 1100 pkgs.pinentry-gnome3;
>  
> -    systemd.defaultUnit = lib.mkIf (xcfg.autorun || dmcfg.enable) "graphical.target";
> +    services.xkb.enable = true;
> +
> +    systemd.defaultUnit = lib.mkIf (config.services.xserver.autorun || dmcfg.enable) "graphical.target";

This unpacking should have been done it the commit that renamed the `xcfg` variable.
