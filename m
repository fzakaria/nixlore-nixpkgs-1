From: "selkie-diligent" <selkie-diligent@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] sourcehut.*: update
Date: Tue, 27 May 2025 22:33:27 +0000
Message-ID: <404203.c2914337329@nixpkgs.nixlore.dev>
In-Reply-To: <404203@nixpkgs.nixlore.dev>
References: <404203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404203#issuecomment-2914337329
X-GitHub-Login: selkie-diligent
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR has introduced several breaking changes, which makes a smooth update almost impossible.

1. It has changed the users of the services, which leads to unnecessary permission problems. In addition, systemd complains that it does not like usernames with dots.
2. It has changed the stateDir path of each service, which causes the preStart script to re-execute the schema.sql file and now creates new tables/types/etc. on an existing database under a different owner. This also makes it impossible for the alembic database migration tool to perform a migration because of the mixed state of the database.
3. It unnecessarily changes the systemd service file names, which makes my additional changes to the service files go into the void
4. The default repos path is also changed, which means that it no longer matches the paths in the database.

For those who are trying to update: It seems to make the most sense to rename all users back to the old schema, repos path set to the old value and move the stateDirs to the new naming scheme.

I hope you all have up-to-date database backups.

Also, I think, the following issue https://github.com/NixOS/nixpkgs/issues/411553 occurs since this PR
