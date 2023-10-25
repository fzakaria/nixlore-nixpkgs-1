From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] Replace simple activationScripts
Date: Wed, 25 Oct 2023 19:54:01 +0000
Message-ID: <263203.rc1372260125@nixpkgs.nixlore.dev>
In-Reply-To: <263203.rc1370760579@nixpkgs.nixlore.dev>
References: <263203@nixpkgs.nixlore.dev> <263203.rc1370760579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263203#discussion_r1372260125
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

We actually cannot move this into the initrd because this would break initrd-less systems (e.g. containers).  

Normal services are started after basic.target, by which the links already have been established. You would only need /bin/sh earlier if you explicitly order your service earlier. Overall I think its fair to say that the system is not up before basic.target and you shouldn't expect the existence of much. For example you might not even have /tmp or /var/tmp before that, so why expect /bin/sh?
