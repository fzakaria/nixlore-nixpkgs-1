From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postgresql: add `upgrade.*` options
Date: Wed, 17 Jul 2024 16:59:05 +0000
Message-ID: <327966.rc1681389589@nixpkgs.nixlore.dev>
In-Reply-To: <327966.patch.f8e2d2207341@nixpkgs.nixlore.dev>
References: <327966@nixpkgs.nixlore.dev> <327966.patch.f8e2d2207341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327966#discussion_r1681389589
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/postgresql.nix b/nixos/modules/services/databases/postgresql.nix
> @@ -59,6 +59,32 @@ let
> [...]
> +    name = "upgrade.sh";
> +    text = ''
> +      if ! [[ -e "${cfg.databaseDir}/current" ]]; then
> +        echo "No old data found, assuming fresh deployment"
> +        exit 0
> +      fi
> +
> +      if [[ "$(tr --delete '[:space:]' <"${cfg.databaseDir}/current/PG_VERSION")" == "${postgresql.psqlSchema}" ]]; then

```suggestion
      if [[ "$(cat "${cfg.databaseDir}/current/PG_VERSION")" == "${postgresql.psqlSchema}" ]]; then
```
The default file postgres creates has no extra spaces
