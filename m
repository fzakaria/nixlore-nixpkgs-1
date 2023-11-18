From: "tejing1" <tejing1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Bitwarden directory connector: init
Date: Sat, 18 Nov 2023 04:26:03 +0000
Message-ID: <265783.rc1398069073@nixpkgs.nixlore.dev>
In-Reply-To: <265783.rc1398061010@nixpkgs.nixlore.dev>
References: <265783@nixpkgs.nixlore.dev> <265783.rc1398061010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265783#discussion_r1398069073
X-GitHub-Login: tejing1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/bitwarden-directory-connector.nix b/nixos/modules/services/security/bitwarden-directory-connector.nix
> @@ -0,0 +1,327 @@
> [...]
> +              | .[$account].directoryConfigurations.ldap |= $ldap_data
> +              | .[$account].directorySettings.organizationId |= $orgID
> +              | .[$account].directorySettings.sync |= $sync_data' \
> +              --argjson ldap_data ${escapeShellArg ldap_data} \
> +              --arg orgID "''${BW_CLIENTID//organization.}" \
> +              --argjson sync_data ${escapeShellArg sync_data} \
> +              ${escapeShellArg cfg.directory}/data.json \
> +              > ${escapeShellArg cfg.directory}/data.json.tmp

All of these are needed. `ldap_data` and `sync_data` are raw json, which almost certainly contains shell-meaningful characters (like `{`, `}`...), and as noted above, `cfg.directory` is a user-supplied file path, and may contain shell-meaningful characters.
