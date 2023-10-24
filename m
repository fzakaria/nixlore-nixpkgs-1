From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] Replace simple activationScripts
Date: Tue, 24 Oct 2023 20:10:40 +0000
Message-ID: <263203.rc1370760579@nixpkgs.nixlore.dev>
In-Reply-To: <263203@nixpkgs.nixlore.dev>
References: <263203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263203#discussion_r1370760579
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/shells-environment.nix b/nixos/modules/config/shells-environment.nix
> @@ -210,14 +210,10 @@ in
> [...]
> -        # (notably the system() function) won't work.
> -        mkdir -m 0755 -p /bin
> -        ln -sfn "${cfg.binsh}" /bin/.sh.tmp
> -        mv /bin/.sh.tmp /bin/sh # atomically replace /bin/sh
> -      '';
> +    systemd.tmpfiles.rules = [
> +      "d /bin 0755 -"
> +      "L+ /bin/sh - - - - ${cfg.binsh}"

isn't this too late? `/bin/sh` could be used well before `systemd-tmpfiles-setup.service` runs. Same goes for `/usr/bin/env`, though to a lesser degree since `/bin/sh` is used by `system(3)`.
