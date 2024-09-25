From: "MinerSebas" <MinerSebas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/doc/immich: init
Date: Wed, 25 Sep 2024 01:45:19 +0000
Message-ID: <344300.rc1774293130@nixpkgs.nixlore.dev>
In-Reply-To: <344300.patch.2d4b7ce5e5ee@nixpkgs.nixlore.dev>
References: <344300@nixpkgs.nixlore.dev> <344300.patch.2d4b7ce5e5ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344300#discussion_r1774293130
X-GitHub-Login: MinerSebas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/immich.md b/nixos/modules/services/web-apps/immich.md
> @@ -0,0 +1,265 @@
> [...]
> +--- a/immich.sql
> ++++ b/immich.sql
> +@@ -10,7 +10,7 @@ SET lock_timeout = 0;
> + SET idle_in_transaction_session_timeout = 0;
> + SET client_encoding = 'UTF8';
> + SET standard_conforming_strings = on;
> +-SELECT pg_catalog.set_config('search_path', '', false);
> ++SELECT pg_catalog.set_config('search_path', 'public', false);

The immich documentation at https://immich.app/docs/administration/backup-and-restore also adds `pg_catalog`.
```suggestion
+SELECT pg_catalog.set_config('search_path', 'public, pg_catalog', false);
```
