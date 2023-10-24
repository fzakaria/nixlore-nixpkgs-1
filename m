From: "gaykitty" <gaykitty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] Replace simple activationScripts
Date: Tue, 24 Oct 2023 22:15:51 +0000
Message-ID: <263203.rc1370871275@nixpkgs.nixlore.dev>
In-Reply-To: <263203.rc1370859468@nixpkgs.nixlore.dev>
References: <263203@nixpkgs.nixlore.dev> <263203.rc1370859468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263203#discussion_r1370871275
X-GitHub-Login: gaykitty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/stargazer.nix b/nixos/modules/services/web-servers/stargazer.nix
> @@ -204,11 +204,9 @@ in
> [...]
>      # Create default cert store
> -    system.activationScripts.makeStargazerCertDir =
> -      lib.optionalAttrs (cfg.store == /var/lib/gemini/certs) ''
> -        mkdir -p /var/lib/gemini/certs
> -        chown -R ${cfg.user}:${cfg.group} /var/lib/gemini/certs
> -      '';
> +    systemd.tmpfiles.rules = [
> +      ''d /var/lib/gemini/certs - "${cfg.user}" "${cfg.group}" -''

The recursive chown should not be necessary as any files created in that directory should already have the correct permissions. This change appears to remove the conditionality of that directory being created, I'd prefer to maintain that if possible. 

I'm not familiar with `systemd.tmpfiles.rules` but it's name and description would suggest it's for *temporary* files, which these cert are not. They should **never** be automatically deleted. Can someone clarify the behavior of this directive for me?
