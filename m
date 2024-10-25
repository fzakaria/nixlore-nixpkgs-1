From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Postgres service module blocks WAL restoration
Date: Fri, 25 Oct 2024 19:58:20 +0000
Message-ID: <346886.c2438690535@nixpkgs.nixlore.dev>
In-Reply-To: <346886@nixpkgs.nixlore.dev>
References: <346886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/346886#issuecomment-2438690535
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, looking at `postStart` here: https://github.com/NixOS/nixpkgs/blob/8f0377b2b83c3ff5d1670f2dff5e6388cc4deb84/nixos/modules/services/databases/postgresql.nix#L563-L605 ...

It seems quite clear that the latter part of this (ensureDatabases / ensureUsers) depends on a read-write connection being available. The while loop before only checks for *any* connection. Imho, this is clearly wrong.

> As I mentioned above, this will delay the unit being ready and thus also any other unit with an After=postgresql.service set. Also, I'm not sure how this interacts with timeouts.

I'd assume that in the case of OP, the biggest delay is in doing the restore - which is waited for with the current implementation anyway. I don't have much experience with neither systemd nor restoring from backup, though.

> `Oct 06 09:57:04 discourse-data postgres[32806]: [32806] LOG:  database system is ready to accept read-only connections`

I don't understand, yet, why the database ends up accepting read-only connections after this restore, though. Googling for some random logs for PITR gives me this: https://www.pythian.com/blog/technical-track/your-complete-guide-point-in-time-restore-pitr-using-pg_basebackup. There is a log which never shows that "read-only" line but ends in "is ready to accept connections". Maybe it's possible to fix this by changing the restore procedure somehow?

@kr-nn could you create a reproducer for this in form of a nixos test? Then it would be much clearer what the actual restore commands etc. are.
