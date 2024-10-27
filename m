From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Postgres service module blocks WAL restoration
Date: Sun, 27 Oct 2024 10:41:38 +0000
Message-ID: <346886.c2439962118@nixpkgs.nixlore.dev>
In-Reply-To: <346886@nixpkgs.nixlore.dev>
References: <346886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/346886#issuecomment-2439962118
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The ready-state while read-only is signaled to systemd here:

https://github.com/postgres/postgres/blob/e18512c000eeb0da3509c37ef4a3ce0530b396bd/src/backend/postmaster/postmaster.c#L3565-L3582

So:
- Base Backup is restored
- Read-only connections are allowed and systemd is notified
- WAL is restored
- Write connections are allowed

This causes potentially longer delays in two steps: During base backup restore and during WAL replay.

We currently only wait for *any* connections in `postStart`, which will always be fast - but it breaks. If we wait for a read-write connection there, then we need to wait for WAL restore, which could take quite some time. Thus @Ma27's concern about a potential systemd timeout.

If I read the code right, then PostgreSQL will notify systemd with `READY=1` after allowing read-only connection, but also after promoting, so allowing write connections. I wonder whether there would be a way to:
- check whether write connections are accepted in `postStart` (or rather whether we are still in restore)
- and if we are still replaying, then issue `READY=0` somehow? ...
- ... hoping that PostgreSQL's READY=1 after promoting would trigger `postStart` again?
