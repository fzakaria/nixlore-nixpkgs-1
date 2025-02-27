From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/doc/immich: init
Date: Thu, 27 Feb 2025 12:22:20 +0000
Message-ID: <344300.rc1973475382@nixpkgs.nixlore.dev>
In-Reply-To: <344300.patch.2d4b7ce5e5ee@nixpkgs.nixlore.dev>
References: <344300@nixpkgs.nixlore.dev> <344300.patch.2d4b7ce5e5ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344300#discussion_r1973475382
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/immich.md b/nixos/modules/services/web-apps/immich.md
> @@ -0,0 +1,269 @@
> [...]
> +guide is not going to modify the original database, it might still be
> +advisable in case something goes wrong.
> +
> +Example -- assuming your Immich database is running in a container
> +named `immich_postgres`:
> +
> +```console
> +# docker exec immich_postgres pg_dump --username immich immich > /var/backup/immich.sql

The username needs to be postgres here. 

```suggestion
# docker exec immich_postgres pg_dump --username postgres immich > /var/backup/immich.sql
```

If this is not postgres in regular setups people actually have, perhaps this should be an env var too.
