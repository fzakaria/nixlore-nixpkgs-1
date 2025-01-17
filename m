From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/rustic: init module
Date: Fri, 17 Jan 2025 10:26:48 +0000
Message-ID: <373042.rc1919890345@nixpkgs.nixlore.dev>
In-Reply-To: <373042.rc1919724615@nixpkgs.nixlore.dev>
References: <373042@nixpkgs.nixlore.dev> <373042.rc1919724615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373042#discussion_r1919890345
X-GitHub-Login: Ma27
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

> because the password to the backup repo will (should) be readable only by root.

This sounds like a use for `LoadCredential` though.
