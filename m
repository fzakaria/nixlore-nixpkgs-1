From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/doc/immich: init
Date: Fri, 27 Sep 2024 04:00:50 +0000
Message-ID: <344300.rc1777978134@nixpkgs.nixlore.dev>
In-Reply-To: <344300.patch.2d4b7ce5e5ee@nixpkgs.nixlore.dev>
References: <344300@nixpkgs.nixlore.dev> <344300.patch.2d4b7ce5e5ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344300#discussion_r1777978134
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/immich.md b/nixos/modules/services/web-apps/immich.md
> @@ -0,0 +1,276 @@
> [...]
> +See [this StackOverflow comment](https://stackoverflow.com/questions/49702964/postgres-import-to-rds-could-not-execute-query-error-type-earth-does-not-ex#comment86441215_49702964)
> +and [Immich "Backup and Restore" documentation](https://immich.app/docs/administration/backup-and-restore/)
> +for more information.
> +
> +To work around this issue, we can adjust the `search_path` variable
> +in the database dump. This variable is set within the first 20
> +lines of your database dump, so you can just open up your database
> +dump in your preferred text editor and apply the following changes:

Opening a DB dump in a text editor has issues. It'd be better to just put another `sed` command here.
