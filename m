From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] Replace simple activationScripts
Date: Wed, 25 Oct 2023 20:16:12 +0000
Message-ID: <263203.rc1372279799@nixpkgs.nixlore.dev>
In-Reply-To: <263203.rc1370760579@nixpkgs.nixlore.dev>
References: <263203@nixpkgs.nixlore.dev> <263203.rc1370760579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263203#discussion_r1372279799
X-GitHub-Login: nikstur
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

I'm not sure I agree. This has become somewhat mainstream, systemd supports hermetic /usr where everything else is created from the /usr tree and apparently Fedora works well with that. 

However, I'm happy to order it early as you want. Just tell me where to order it.
