From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/rustic: init module
Date: Fri, 17 Jan 2025 23:17:33 +0000
Message-ID: <373042.rc1920863985@nixpkgs.nixlore.dev>
In-Reply-To: <373042.rc1919724615@nixpkgs.nixlore.dev>
References: <373042@nixpkgs.nixlore.dev> <373042.rc1919724615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373042#discussion_r1920863985
X-GitHub-Login: Ekleog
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

Thank you for your research about `pg_read_all_data`!

However, I'd disagree about both `DynamicUser` and `CacheDirectory`. By using a regular user with the default rustic repo cache, we allow the user to easily run `sudo rustic restore`, `sudo -u rustic-postgres-ro rustic snapshots`, etc.

I do believe this is an important use case, and would feel quite sad if restoring or listing snapshots were any more complex than it could be — good restoring UX is much more important than good backup UX, as restores usually happen in a rush and under stress.

With this in mind, here is the new plan for changes I'm thinking of:
1. Rework the `backups` set to not be attrsOf (sum type), and instead be `backups.files = attrsOf submodule; backup.postgres = attrsOf submodule; backup.command = attrsOf submodule`. This will allow to define them in terms of one another (esp. if we ever get a mysql/mariadb backup option that'd literally be an alias for command with a predefined command), and the sum type doesn't actually bring much value but does add complexity.
2. Add to the common backup options a `runAs` and a `credentialsProfile` option, that'd get loaded by systemd credentials and passed as an additional `-P` argument. `runAs` runs the systemd service as this user.
3. `credentialsProfile` is always mandatory, unless `backups.credentialsProfile` is set, in which case it gets automatically used. This is to discourage people from having their credentials in the nix store 
4. For files backups, `runAs` defaults to root
5. For command backups, `runAs` is mandatory
6. For postgres backups, `runAs` defaults to `rustic-postgres-ro`, which gets `pg_read_all_data` permissions on the postgres databases (I'll test this role on my database and confirm bit-perfect equivalence with a backup made with `postgres`; if it's not I'll just keep `postgres` for now)

WDYT about this updated plan?
