From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/rustic: init module
Date: Fri, 17 Jan 2025 11:49:51 +0000
Message-ID: <373042.rc1920080365@nixpkgs.nixlore.dev>
In-Reply-To: <373042.rc1919724615@nixpkgs.nixlore.dev>
References: <373042@nixpkgs.nixlore.dev> <373042.rc1919724615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373042#discussion_r1920080365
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

Ooh I hadn't known about that! It's very interesting, thank you :)

Here are the changes that come to mind now that you mention it:
- Rework the `backups` set to not be attrsOf (sum type), and instead be backups.files = attrsOf submodule; backup.postgres = attrsOf submodule and backup.command = attrsOf submodule. This will allow to define them in terms of one another (esp. if we ever get a mysql/mariadb backup option that'd literally be an alias for command with a predefined command), and the sum type doesn't actually bring much value.
- Add to the common backup options a `runAs` and a `credentialsProfile` option, that'd get loaded by systemd credentials and passed as an additional `-P` argument. `runAs` runs the systemd service as this user.
- `credentialsProfile` is always mandatory, unless `backups.credentialsProfile` is set, in which case it gets automatically used. This is to discourage people from having their credentials in the nix store 
- For files backups, `runAs` defaults to root
- For command backups, `runAs` is mandatory
- For postgres backups, `runAs` defaults to `postgres`

Now, the main question I'm left with is: how to make it as easy as possible for the user to restore/run manual commands like snapshot listing? They can always use `-P /root/the-password`, but eg. the absence of `.toml` is pretty counter-intuitive. But OTOH each backup could have different creds, so I can't just add a wrapped rustic to systemPackages. But then maybe we can just ignore this problem anyway.

WDYT, both about the changes ideas and the "run manually" problem?
