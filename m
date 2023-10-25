From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] Replace simple activationScripts
Date: Wed, 25 Oct 2023 20:00:56 +0000
Message-ID: <263203.rc1372266357@nixpkgs.nixlore.dev>
In-Reply-To: <263203.rc1370760579@nixpkgs.nixlore.dev>
References: <263203@nixpkgs.nixlore.dev> <263203.rc1370760579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263203#discussion_r1372266357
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

Of course NixOS has never respected FHS, but there's a reason that an exception was made for `/bin/sh` and `/usr/bin/env`, and I think breaking that would be a bridge too far
