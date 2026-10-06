From: "ibizaman" <ibizaman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/state: initialize requirements document
Date: Tue, 06 Oct 2026 12:17:15 +0000
Message-ID: <267365.c6016043852@nixpkgs.nixlore.dev>
In-Reply-To: <267365@nixpkgs.nixlore.dev>
References: <267365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267365#issuecomment-6016043852
X-GitHub-Login: ibizaman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for writing this. I agree wholeheartedly that we must have a better story about state management in NixOS.

> Restore state from backup location
> ...
> the closest we can get to CAS with e.g. database state
is backups / snapshots. With this, even a single state assertion of
sufficient size could take hours.

In practice, this pushed me to embrace filesystem snapshots instead of relying solely on backups.

Also some (most?) upstream services do not support migrating down so there's no other way than to rely on backing up or snapshotting state.

> This makes `switch-boot` an ideal location to consider for an
extension point.  Instead of creating ad-hoc points of convergence
(ensure options), we can use the existing one, and make it more robust
at the same time.

I've got an opened PR about creating a system-wide snapshot before activation. I'm not sure this adds it at the same place you're thinking of but it's close. https://github.com/NixOS/nixpkgs/pull/535406

> ensure smacks of convergent configuration management. NixOS is special because it describes what is.
> So we want to take a close look at what we can do to keep the magic sprinkles, while getting into the thick of it.

We would need something that works like this:

1. Generate a config with the wanted state that upstream service accepts. For example, which users should be created and their password.
2. Create a new isolated database and start an isolated service on it and let it do the migration. Possible in their own derivation but with an environment more like a NixOS VM test.
3. If everything succeeds, take that database output, compare it to the current one and somehow generate a diff. This diff could be then be one of the steps in the migration.

I like the idea in principle but generating the diff is IMO the hardest part. How do we know what table and rows are relevant? Seeing it like that, databases mix stateful and declarative data so it's hard to just look at the database without having some context about the service itself. Also what if some more changes are added to the prod database in the meantime? We nearly need something like a CRDT in place of the diff.

Another way would be to:

1. Generate the config the same way.
2. Take a snapshot of the current database, somehow copy the snapshot and apply it to a new isolated database, then start an isolated service on it and let it do its migration.
3. If everything succeeds, take that database output and replace the current database with it.

Here also there are some issues. Like, how do we create the initial snapshot? Taking the whole database in one snapshot is unscalable above 100MBs. Also, if we take a partial snapshot, how do we know which table to take the snapshot of? And similarly, we're

All that to say, I think for this to work we need upstream support.

For the sake of completeness, the current ensure-style options support this workflow as far as I understand:

1. Generate the config the same way.
2. Take a snapshot of the current database, start the service with the new config and let the service do its migration.
3. If everything succeeds, you're done. If not, you need to rollback to the snapshot taken beforehand.

I did some work in my project to make this possible for Immich already https://github.com/ibizaman/selfhostblocks/pull/873. I don't see this being upstreamed in nixpkgs as it is though. Although the end result is pretty cool IMO!
