From: "tejing1" <tejing1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Bitwarden directory connector: init
Date: Mon, 13 Nov 2023 00:21:30 +0000
Message-ID: <265783.rc1390516622@nixpkgs.nixlore.dev>
In-Reply-To: <265783.rc1390504522@nixpkgs.nixlore.dev>
References: <265783@nixpkgs.nixlore.dev> <265783.rc1390504522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265783#discussion_r1390516622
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

Oh, I did my suggestion a little wrong. I misread and thought the bash variable `$account` contained a raw string. Looks like it contains a json string literal.

Honestly, this whole section should be condensed down to a single `jq` call, probably.

```suggestion
            jq '.authenticatedAccounts[0] as $account
              | .[$account].directoryConfigurations.ldap = $ldap_data
              | .[$account].directorySettings.organizationId = $orgID
              | .[$account].directorySettings.sync = $sync_data' \
              --argjson ldap_data ${escapeShellArg ldap_data} \
              --arg orgID "''${BW_CLIENTID//organization.}" \
              --argjson sync_data ${escapeShellArg sync_data} \
              ${escapeShellArg cfg.directory}/data.json \
              > ${escapeShellArg cfg.directory}/data.json.tmp
            mv -f -- ${escapeShellArg cfg.directory}/data.json.tmp ${escapeShellArg cfg.directory}/data.json
```
