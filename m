From: "tejing1" <tejing1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Bitwarden directory connector: init
Date: Sat, 18 Nov 2023 04:23:29 +0000
Message-ID: <265783.rc1398068496@nixpkgs.nixlore.dev>
In-Reply-To: <265783.rc1398060981@nixpkgs.nixlore.dev>
References: <265783@nixpkgs.nixlore.dev> <265783.rc1398060981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265783#discussion_r1398068496
X-GitHub-Login: tejing1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/bitwarden-directory-connector.nix b/nixos/modules/services/security/bitwarden-directory-connector.nix
> @@ -0,0 +1,327 @@
> [...]
> +              | .[$account].directorySettings.sync |= $sync_data' \
> +              --argjson ldap_data ${escapeShellArg ldap_data} \
> +              --arg orgID "''${BW_CLIENTID//organization.}" \
> +              --argjson sync_data ${escapeShellArg sync_data} \
> +              ${escapeShellArg cfg.directory}/data.json \
> +              > ${escapeShellArg cfg.directory}/data.json.tmp
> +
> +            mv -f -- ${escapeShellArg cfg.directory}/data.json.tmp ${escapeShellArg cfg.directory}/data.json

A trap's not a bad idea, but the trap should be an `rm` command that catches any files that might be temporarily in play. The `mv` command being used here needs to happen at this specific time, and doesn't make sense to use a trap for.

Edit: On reread, it seems this is what you meant?
