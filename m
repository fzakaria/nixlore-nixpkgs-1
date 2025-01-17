From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/rustic: init module
Date: Fri, 17 Jan 2025 09:48:23 +0000
Message-ID: <373042.rc1919839065@nixpkgs.nixlore.dev>
In-Reply-To: <373042.rc1919724615@nixpkgs.nixlore.dev>
References: <373042@nixpkgs.nixlore.dev> <373042.rc1919724615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373042#discussion_r1919839065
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

So the `${pkgs.sudo}/bin/sudo` is actually on purpose: this service does not require gaining any privileges, and will already run as root. So we don't need a wrapper to use sudo only to lower privileges.

The service needs to be run as root anyway, because the password to the backup repo will (should) be readable only by `root`.

Based on that, the only part we could additionally drop permissions for would be just running the `pg_dump/pg_dumpall` command. And TBH I'm not sure it'd be worth adding infrastructure just to run these very specific commands without read rights, as they're made to be run as the postgres superuser.

Does that make sense?
