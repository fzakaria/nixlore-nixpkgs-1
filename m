From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/doc/immich: init
Date: Thu, 27 Feb 2025 12:20:51 +0000
Message-ID: <344300.rc1973473309@nixpkgs.nixlore.dev>
In-Reply-To: <344300.patch.2d4b7ce5e5ee@nixpkgs.nixlore.dev>
References: <344300@nixpkgs.nixlore.dev> <344300.patch.2d4b7ce5e5ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344300#discussion_r1973473309
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/immich.md b/nixos/modules/services/web-apps/immich.md
> @@ -0,0 +1,269 @@
> [...]
> +To ensure data consistency, you should stop your current Immich
> +instance. Otherwise, your backups/database dumps might not be in
> +sync. Make sure to keep your current Postgres instance running, so we
> +can create database dumps later.
> +
> +Example:
> +```console
> +# docker stop immich_server immich_machine_learning

Nit:

The way I did it which I think is slightly better is to `docker compose down` and then `docker compose up database`. This ensures only the DB is running which is what we want in this step.
