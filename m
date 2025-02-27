From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/doc/immich: init
Date: Thu, 27 Feb 2025 12:18:46 +0000
Message-ID: <344300.rc1973470130@nixpkgs.nixlore.dev>
In-Reply-To: <344300.patch.2d4b7ce5e5ee@nixpkgs.nixlore.dev>
References: <344300@nixpkgs.nixlore.dev> <344300.patch.2d4b7ce5e5ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344300#discussion_r1973470130
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/immich.md b/nixos/modules/services/web-apps/immich.md
> @@ -0,0 +1,269 @@
> [...]
> +sure to either set those in your shell or replace them with the actual
> +values.
> +
> +### Assumptions {#module-immich-migrating-from-docker-compose-assumptions}
> +
> +These are assumptions and goals of this migration guide:
> +
> +1. Your current installation's database name and username is `immich`.

This assumption was not true for me and apparently multiple others too.

There needs to be a step that does:

    sed -i 's/OWNER TO postgres/OWNER TO immich/g'

Otherwise you get confusing errors on startup such as "Must be owner of table exif" or that the table migrations already exists.
