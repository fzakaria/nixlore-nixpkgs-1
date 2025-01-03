From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Immich upgrades might fail because of pgvectors indices
Date: Fri, 03 Jan 2025 16:43:34 +0000
Message-ID: <367967.c2569521374@nixpkgs.nixlore.dev>
In-Reply-To: <367967@nixpkgs.nixlore.dev>
References: <367967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/367967#issuecomment-2569521374
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * finally `SELECT pgvectors_upgrade();`

That should be done by Immich regardless of the Docker setup: https://github.com/immich-app/immich/blob/v1.123.0/server/src/repositories/database.repository.ts#L104

> To install Immich on NixOS 24.05, I "sideloaded" the NixOS module & the package from the unstable branch at that time.

Maybe the Postgres version on 24.05 was too old.

> I then upgraded my VM now to 24.11

Or more likely, this upgrade changed the default Postgres version.
Does someone know if Immich stores the version of Postgres used so we can run this upgrade if it changes?
Does it make sense to always run `pgvectors_upgrade()` in `immich-pgvectors-setup.sql`?
