From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/doc/immich: init
Date: Thu, 26 Sep 2024 08:51:41 +0000
Message-ID: <344300.rc1776655892@nixpkgs.nixlore.dev>
In-Reply-To: <344300.rc1776620024@nixpkgs.nixlore.dev>
References: <344300@nixpkgs.nixlore.dev> <344300.rc1776620024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344300#discussion_r1776655892
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/immich.md b/nixos/modules/services/web-apps/immich.md
> @@ -0,0 +1,277 @@
> [...]
> +advisable in case something goes wrong.
> +
> +Example, assuming your Immich database is running in a container
> +named `immich_postgres`:
> +
> +```console
> +# docker exec immich_postgres pg_dump --username immich immich -f /tmp/immich.sql
> +# docker cp immich_postgres:/tmp/immich.sql /var/backup/immich.sql

I had bad experiences with piping content to/from Docker commands. If you ever add `-t` to a docker exec call, all output will be combined into `stdout` so your piped data would include errors/warnings too.
Maybe we can still apply your suggestion, but with a warning about adding `-t`.
