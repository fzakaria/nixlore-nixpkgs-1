From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Immich upgrades might fail because of pgvectors indices
Date: Fri, 03 Jan 2025 17:18:56 +0000
Message-ID: <367967.c2569566260@nixpkgs.nixlore.dev>
In-Reply-To: <367967@nixpkgs.nixlore.dev>
References: <367967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/367967#issuecomment-2569566260
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> immich=# REINDEX INDEX clip_index;
> REINDEX
> immich=# REINDEX INDEX face_index;
> REINDEX
> ```

That's also done by Immich: https://github.com/immich-app/immich/blob/v1.123.0/server/src/repositories/database.repository.ts#L107-L108
But it's only executed if pgvecto.rs is updated to a new version: https://github.com/immich-app/immich/blob/v1.123.0/server/src/services/database.service.ts#L102-L103
So we should consider writing a patch for upstream that also runs this whenever Postgres is upgraded.
I assume upstream will do that themselves when they [upgrade their Postgres version](https://github.com/immich-app/immich/discussions/14280#discussioncomment-11726244).
