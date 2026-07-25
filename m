From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/postgresql: add ensureDatabases.*.withOptions
Date: Sat, 25 Jul 2026 22:47:23 +0000
Message-ID: <339195.c5080901704@nixpkgs.nixlore.dev>
In-Reply-To: <339195@nixpkgs.nixlore.dev>
References: <339195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339195#issuecomment-5080901704
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> AFAIU the `options` part is a tombstone as soon as the DB is created, correct? I.e. if the DB exists and you change one of the options, nothing happens.
> 
> Doesn't seem very intuitive (or declarative!) to me.
> 
> I think the entire approach here is inherently flawed. Also, the reminder that the ensure* stuff caused major pain during the last two NixOS releases for the postgresql maintainers: #318777, #266270.
> 
> \I'd rather not merge.

@Ma27 I don't think this approach is inherently flawed. The encoding/locale related parameters can't be safely changed after a database is created. It would require a full db dump & restore with the new settings, and I don't think that's something we should automate (especially since we don't automate migrating major pg versions).

Without something like this PR, there's no way you can use `ensureDatabase` & also configure the locale settings - forcing users who need something different from the defaults to write a custom init script / manually create the table. For a more specific use case: `matrix-synapse` will refuse to setup a database without `LC_COLLATE=C` & `LC_CTYPE=C`:
- https://matrix-org.github.io/synapse/latest/postgres.html#set-up-database
- https://matrix-org.github.io/synapse/latest/postgres.html#fixing-incorrect-collate-or-ctype

Maybe renaming `withOptions` → `createParameters` / `initialSettings` would make it clearer that these options are only set when the database is created?

We could potentially also generate `ALTER DATABASE` commands for anything that can be changed after creating the database (see https://www.postgresql.org/docs/current/sql-alterdatabase.html), but that may over-complicate things since we can't do that for every parameter.
