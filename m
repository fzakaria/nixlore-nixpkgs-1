From: "Silver-Golden" <Silver-Golden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Bitwarden directory connector: init
Date: Mon, 13 Nov 2023 07:36:55 +0000
Message-ID: <265783.rc1390705639@nixpkgs.nixlore.dev>
In-Reply-To: <265783.rc1390602130@nixpkgs.nixlore.dev>
References: <265783@nixpkgs.nixlore.dev> <265783.rc1390602130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265783#discussion_r1390705639
X-GitHub-Login: Silver-Golden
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

Moved it up to where the config file is created, fits better there.
