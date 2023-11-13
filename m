From: "tejing1" <tejing1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Bitwarden directory connector: init
Date: Mon, 13 Nov 2023 03:56:21 +0000
Message-ID: <265783.rc1390602130@nixpkgs.nixlore.dev>
In-Reply-To: <265783@nixpkgs.nixlore.dev>
References: <265783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265783#discussion_r1390602130
X-GitHub-Login: tejing1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/bitwarden-directory-connector.nix b/nixos/modules/services/security/bitwarden-directory-connector.nix
> @@ -0,0 +1,328 @@
> [...]
> +              --argjson ldap_data ${escapeShellArg ldap_data} \
> +              --arg orgID "''${BW_CLIENTID//organization.}" \
> +              --argjson sync_data ${escapeShellArg sync_data} \
> +              ${escapeShellArg cfg.directory}/data.json \
> +              > ${escapeShellArg cfg.directory}/data.json.tmp
> +
> +            mv -f -- ${escapeShellArg cfg.directory}/data.json.tmp ${escapeShellArg cfg.directory}/data.json
> +            chmod 600 ${escapeShellArg cfg.directory}/data.json

There's still a small window of readability here. How about this, just to be 100% safe:
```suggestion
            touch -- ${escapeShellArg cfg.directory}/data.json.tmp
            chmod 600 -- ${escapeShellArg cfg.directory}/data.json.tmp

            jq '.authenticatedAccounts[0] as $account
              | .[$account].directoryConfigurations.ldap |= $ldap_data
              | .[$account].directorySettings.organizationId |= $orgID
              | .[$account].directorySettings.sync |= $sync_data' \
              --argjson ldap_data ${escapeShellArg ldap_data} \
              --arg orgID "''${BW_CLIENTID//organization.}" \
              --argjson sync_data ${escapeShellArg sync_data} \
              ${escapeShellArg cfg.directory}/data.json \
              > ${escapeShellArg cfg.directory}/data.json.tmp

            mv -f -- ${escapeShellArg cfg.directory}/data.json.tmp ${escapeShellArg cfg.directory}/data.json
```
