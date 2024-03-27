From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/hyprland: Add systemd.setPath.enable option to include system and user bin directory in PATH
Date: Wed, 27 Mar 2024 11:09:52 +0000
Message-ID: <298896.rc1540903427@nixpkgs.nixlore.dev>
In-Reply-To: <298896.patch.dfa44e80da5f@nixpkgs.nixlore.dev>
References: <298896@nixpkgs.nixlore.dev> <298896.patch.dfa44e80da5f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298896#discussion_r1540903427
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

```suggestion
        DefaultEnvironment="PATH=$PATH:/run/current-system/sw/bin:/run/wrappers/bin"
```
The rest are either not needed or non-existent on my system.

If the user wishes, they can simply `exec-once = dbus-update-activation-environment --systemd --all` in their hyprland config to pull in all env vars, including the PATH they have set up.
