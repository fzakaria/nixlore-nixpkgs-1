From: "Silver-Golden" <Silver-Golden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Bitwarden directory connector: init
Date: Mon, 13 Nov 2023 00:43:21 +0000
Message-ID: <265783.rc1390523722@nixpkgs.nixlore.dev>
In-Reply-To: <265783.rc1390504522@nixpkgs.nixlore.dev>
References: <265783@nixpkgs.nixlore.dev> <265783.rc1390504522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265783#discussion_r1390523722
X-GitHub-Login: Silver-Golden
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

That worked scarily well.  
``escapeShellArg cfg.directory`` is in case the user has their path in quotes right (``"/path to/dir"``).  
``BW_CLIENTID//organization.`` never seen this before, where ye cna call an env var and strip it all in one go, neat.  
Overall seems like ye are quite used to ``jq``, I am taking notes :D
