From: "tejing1" <tejing1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Bitwarden directory connector: init
Date: Sun, 12 Nov 2023 03:32:40 +0000
Message-ID: <265783.rc1390324288@nixpkgs.nixlore.dev>
In-Reply-To: <265783.r1726166098@nixpkgs.nixlore.dev>
References: <265783@nixpkgs.nixlore.dev> <265783.r1726166098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265783#discussion_r1390324288
X-GitHub-Login: tejing1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/bitwarden-directory-connector.nix b/nixos/modules/services/security/bitwarden-directory-connector.nix
> @@ -0,0 +1,346 @@
> [...]
> +            sed -i 's/"ldap": null/"ldap": ${sed_string ldap_data}/' ${cfg.directory}/data.json
> +
> +            # set the client id
> +            orgID=$(echo $BW_CLIENTID | sed 's/organization\.//g')
> +            sed -i "s/\"organizationId\": null/\"organizationId\": \"$orgID\"/" ${cfg.directory}/data.json
> +
> +            # and sync data
> +            sed -i 's/"sync": null/"sync": ${sed_string sync_data}/' ${cfg.directory}/data.json

I'm a bit leery of using `sed` on json data. `jq` is a much more robust tool for the job.
