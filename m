From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/rustic: init module
Date: Fri, 17 Jan 2025 16:22:10 +0000
Message-ID: <373042.rc1920436614@nixpkgs.nixlore.dev>
In-Reply-To: <373042.rc1919724615@nixpkgs.nixlore.dev>
References: <373042@nixpkgs.nixlore.dev> <373042.rc1919724615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373042#discussion_r1920436614
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/rustic.nix b/nixos/modules/services/backup/rustic.nix
> @@ -0,0 +1,445 @@
> [...]
> +            serviceConfig = {
> +              Type = "oneshot";
> +              User = "root";
> +              ExecStart = "${
> +                backupConfigToCmd k {
> +                  command = v.postgres // {
> +                    filename = "${v.postgres.prefix}/globals.sql";
> +                    command = "${pkgs.sudo}/bin/sudo -u postgres ${config.services.postgresql.package}/bin/pg_dumpall --globals-only";

Note that I am not part of the postgres maintainers, so take the following with a grain of salt.

A handful of modules across nixpkgs implement either of the approaches documented in https://nixos.org/manual/nixos/unstable/#module-services-postgres-initializing-extra-permissions to bootstrap users, database tables, or enable extensions.

You can find most by searching for either `User = "postgres"` or `$PSQL`.

A read-only user for backups should, based on my reading I did a while ago, simply use the `pg_read_all_data` role from <https://www.postgresql.org/docs/15/predefined-roles.html>.

For example:
```nix
systemd.services.postgresql.postStart = lib.mkAfter ''
  $PSQL -c 'GRANT "pg_read_all_data" TO "rustic-postgres-ro";'
'';
```
Note that this restarts `postgres.service` on initial deploy unlike the oneshot/sidecar approach.

Then your actual service that does the backup could use
```nix
serviceConfig = {
  User = "rustic-postgres-ro";
  DynamicUser = true;
};
```
and whatever credentials you may need should likely use the above-mentioned `LoadCredentials`.

You may also want to set and configure `CacheDirectory` for the local repo cache.
