From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/hyprland: Add systemd.setPath.enable option to include system and user bin directory in PATH
Date: Wed, 27 Mar 2024 16:08:51 +0000
Message-ID: <298896.rc1541413639@nixpkgs.nixlore.dev>
In-Reply-To: <298896.rc1540903427@nixpkgs.nixlore.dev>
References: <298896@nixpkgs.nixlore.dev> <298896.rc1540903427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298896#discussion_r1541413639
X-GitHub-Login: JohnRTitor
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

Thanks for the suggestion, just one thing though, `/etc/profiles/per-user/$USER/bin` is used for storing user specific packages and also home-manager packages (in some cases). The rest of the path's are taken from `echo $PATH` on a local terminal.

Running `ls /etc/profiles/per-user/masum/bin/` on my system shows up the home manager and user packages.
```
accessdb        deluge-web  git-credential-netrc  lexgrog      nslookup    sar                   soffice               which
alacritty       delv        git-cvsserver         libreoffice  nsupdate    sbase                 starship              zsh
ani-cli         difft       git-http-backend      lsof         pcilmr      scalar                swriter               zstd
```


And you are right, I should have been more careful with commit naming. :D
