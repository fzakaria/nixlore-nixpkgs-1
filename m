From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/rustic: init module
Date: Tue, 14 Jan 2025 22:26:00 +0000
Message-ID: <373042.rc1915693919@nixpkgs.nixlore.dev>
In-Reply-To: <373042.rc1915189352@nixpkgs.nixlore.dev>
References: <373042@nixpkgs.nixlore.dev> <373042.rc1915189352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373042#discussion_r1915693919
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/rustic.nix b/nixos/modules/services/backup/rustic.nix
> @@ -0,0 +1,445 @@
> [...]
> +  commonOpts =
> +    v:
> +    if v ? files then
> +      v.files
> +    else if v ? command then
> +      v.command
> +    else if v ? postgres then
> +      v.postgres

Hmm… While it makes sense, it looks to me like the `postgresqlBackup` can only write to a file. Whereas here I'm using the rustic ability of streaming from stdin.

To give an example, I have one database of 13G (a pretty old matrix-synapse database), and I know some people have much bigger databases. I don't really want to write it to disk each day and then delete it for the backups — especially as I'm considering increasing the frequency of backups, thanks to rustic's deduplication.

Modifying the `postgresqlBackup` module to add a `rustic` backup location would be possible, but would likely be pretty complex (from an end-user UI perspective). And I'd argue it'd be even less well-placed there.

As for other databases, I already checked and mysql/mariadb seem to only allow running a global `mysqldump` without the postgresql-specific `pg_dumpall` + `pg_dump` * db; so I don't think it'd make sense to add it as people can just use the `command` backup type to backup all at once. I unfortunately don't know enough about the other databases to comment.

WDYT? If you have any other idea to support no-write-to-disk backup of databases I'd be happy to try it out!

The only alternative I can think of is something like a `dynamic` backup type that'd allow users to give one command that generates a JSON of backups, and then it'd generate one backup per such value. But that'd be pretty hard to use, as exhibited by the current `postgres` backup type — it'd lose the plug-and-play aspect of the nixos expert system :/
