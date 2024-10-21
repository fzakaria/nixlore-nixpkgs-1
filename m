From: "akho" <akho@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/doc/immich: init
Date: Mon, 21 Oct 2024 13:11:55 +0000
Message-ID: <344300.rc1808795553@nixpkgs.nixlore.dev>
In-Reply-To: <344300.patch.2d4b7ce5e5ee@nixpkgs.nixlore.dev>
References: <344300@nixpkgs.nixlore.dev> <344300.patch.2d4b7ce5e5ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344300#discussion_r1808795553
X-GitHub-Login: akho
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/immich.md b/nixos/modules/services/web-apps/immich.md
> @@ -26,4 +26,238 @@ Using the following configuration you can setup a basic installation of Immich:
> [...]
> +guide is not going to modify the original database, it might still be
> +advisable in case something goes wrong.
> +
> +Example -- assuming your Immich database is running in a container
> +named `immich_postgres`:
> +
> +```console
> +# docker exec immich_postgres pg_dump --username immich immich -f /tmp/immich.sql > /var/backup/immich.sql

This will create an empty file at `/var/backup/immich.sql`. You need to drop the `-f /tmp/immich.sql` so that `pg_dump` uses stdout.
