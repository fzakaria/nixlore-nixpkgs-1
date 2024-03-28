From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/hyprland: Add systemd.setPath.enable option to include system and user bin directory in PATH
Date: Thu, 28 Mar 2024 10:04:25 +0000
Message-ID: <298896.rc1542635797@nixpkgs.nixlore.dev>
In-Reply-To: <298896.rc1540903427@nixpkgs.nixlore.dev>
References: <298896@nixpkgs.nixlore.dev> <298896.rc1540903427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298896#discussion_r1542635797
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/wayland/hyprland.nix b/nixos/modules/programs/wayland/hyprland.nix
> @@ -63,6 +72,12 @@ in
>        extraPortals = [ finalPortalPackage ];
>        configPackages = mkDefault [ cfg.finalPackage ];
>      };
> +
> +    systemd = mkIf cfg.systemd.setPath.enable {
> +      user.extraConfig = ''
> +        DefaultEnvironment="PATH=$PATH:/run/current-system/sw/bin:/run/wrappers/bin:/nix/profile/bin:/etc/profiles/per-user/$USER/bin:/nix/var/nix/profiles/default/bin"

Oh, you're right about `/etc/profiles`. You can leave that in then.
