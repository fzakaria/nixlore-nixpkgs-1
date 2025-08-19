From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sabnzbd: module settings, secrets management
Date: Tue, 19 Aug 2025 14:12:24 +0000
Message-ID: <416165.rc2285410124@nixpkgs.nixlore.dev>
In-Reply-To: <416165.patch.e962dc508fd2@nixpkgs.nixlore.dev>
References: <416165@nixpkgs.nixlore.dev> <416165.patch.e962dc508fd2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416165#discussion_r2285410124
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/sabnzbd/default.nix b/nixos/modules/services/networking/sabnzbd/default.nix
> @@ -0,0 +1,605 @@
> [...]
> +    users.groups = mkIf (cfg.group == "sabnzbd") {
> +      sabnzbd = { };
> +    };
> +
> +    systemd.services.sabnzbd =
> +      let
> +        secretIniQuoted = optionalString (cfg.secretsFile != null) "'${cfg.secretsFile}'";
> +        optionalWriteableConfigInclusion = optionalString cfg.allowConfigWrite ''[ -e '${sabnzbdIniPath}' ] && files=('${sabnzbdIniPath}' "''${files[@]}")'';

Same here (`lib.escapeShellArg`), instead of manually adding single quotes.
