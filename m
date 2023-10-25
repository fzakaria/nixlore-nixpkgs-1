From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] Replace simple activationScripts
Date: Wed, 25 Oct 2023 21:36:12 +0000
Message-ID: <263203.rc1372350309@nixpkgs.nixlore.dev>
In-Reply-To: <263203.rc1370859468@nixpkgs.nixlore.dev>
References: <263203@nixpkgs.nixlore.dev> <263203.rc1370859468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263203#discussion_r1372350309
X-GitHub-Login: ElvishJerricco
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

@nikstur I'd still recommend a `Z` line unless @gaykitty advises against it. It just makes sure the whole directory is owned by the right  user.
