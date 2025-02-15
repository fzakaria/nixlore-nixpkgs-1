From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/services.mysql: fix wait for galera cluster sync to be done
Date: Sat, 15 Feb 2025 09:40:11 +0000
Message-ID: <381333.rc1957077473@nixpkgs.nixlore.dev>
In-Reply-To: <381333.patch.e00090dddf76@nixpkgs.nixlore.dev>
References: <381333@nixpkgs.nixlore.dev> <381333.patch.e00090dddf76@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381333#discussion_r1957077473
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/mysql.nix b/nixos/modules/services/databases/mysql.nix
> @@ -433,6 +433,25 @@ in
> [...]
> +          ${lib.optionalString isMariaDB ''
> +            # If MariaDB is used in an Galera cluster, we have to check if the sync is done,
> +            # or it will fail to init the database while joining, so we get in an broken non recoverable state
> +            # so we wait until we have an synced state
> +            if ${cfg.package}/bin/mysql -u ${superUser} -N -e "SHOW VARIABLES LIKE 'wsrep_on'" 2>/dev/null | grep -q 'ON'; then
> +              echo "Galera cluster detected, waiting for node to be synced..."
> +              while true; do
> +                STATE=$(${cfg.package}/bin/mysql -u ${superUser} -N -e "SHOW STATUS LIKE 'wsrep_local_state_comment'" | ${pkgs.gawk}/bin/awk '{print $2}')

```suggestion
                STATE=$(${cfg.package}/bin/mysql -u ${superUser} -N -e "SHOW STATUS LIKE 'wsrep_local_state_comment'" | ${lib.getExe' pkgs.gawk "awk"} '{print $2}')
```
And similar for other invocations
