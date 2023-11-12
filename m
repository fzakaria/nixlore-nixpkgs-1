From: "tejing1" <tejing1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Bitwarden directory connector: init
Date: Sun, 12 Nov 2023 23:17:13 +0000
Message-ID: <265783.rc1390504522@nixpkgs.nixlore.dev>
In-Reply-To: <265783@nixpkgs.nixlore.dev>
References: <265783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265783#discussion_r1390504522
X-GitHub-Login: tejing1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/bitwarden-directory-connector.nix b/nixos/modules/services/security/bitwarden-directory-connector.nix
> @@ -0,0 +1,349 @@
> [...]
> +            rm -f ${cfg.directory}/data.json
> +
> +            # set the client id
> +            orgID=$(echo $BW_CLIENTID | sed 's/organization\.//g')
> +            jq ".[$account].directorySettings.organizationId |= \"$orgID\" " ${cfg.directory}/data1.json > ${cfg.directory}/data2.json
> +
> +            # and sync data
> +            jq ".[$account].directorySettings.sync |= ${json_string sync_data}" ${cfg.directory}/data2.json > ${cfg.directory}/data.json

Rather than pasting data directly into the `jq` script and trying to make sure it's escaped correctly, I'd use `jq`'s `--arg` and `--argjson` options, together with `lib.escapeShellArg`.

```suggestion
            account=$(jq '.authenticatedAccounts[0]?' ${cfg.directory}/data.json)
            jq '.[$account].directoryConfigurations.ldap |= $ldap_data' --arg account "$account" --argjson ldap_data ${lib.escapeShellArg ldap_data} ${cfg.directory}/data.json > ${cfg.directory}/data1.json

            # remove the original
            rm -f ${cfg.directory}/data.json

            # set the client id
            orgID=$(echo $BW_CLIENTID | sed 's/organization\.//g')
            jq '.[$account].directorySettings.organizationId |= $orgID' --arg account "$account" --arg orgID "$orgID" ${cfg.directory}/data1.json > ${cfg.directory}/data2.json

            # and sync data
            jq '.[$account].directorySettings.sync |= $sync_data' --arg account "$account" --argjson sync_data ${lib.escapeShellArg sync_data} ${cfg.directory}/data2.json > ${cfg.directory}/data.json
```
