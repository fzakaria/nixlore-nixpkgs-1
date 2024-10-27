From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Postgres service module blocks WAL restoration
Date: Sun, 27 Oct 2024 10:56:56 +0000
Message-ID: <346886.c2439966407@nixpkgs.nixlore.dev>
In-Reply-To: <346886@nixpkgs.nixlore.dev>
References: <346886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/346886#issuecomment-2439966407
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > and if we are still replaying, then issue READY=0 somehow? ...
> 
> Hmm, if this even possible? 🤔 Would be interesting to see what implications this has on timeouts and dependencies.

I don't think so, no ;)

> > We could also think about removing those three lines via patch:
> 
> Can you elaborate? READY=1 can only be sent from `ExecStart`, not the post-hook so just removing it without any further action would just time out systemd on startup.

READY=1 would still be sent by Postgres eventually - after WAL is restored / the node is promoted. But yeah, no idea what to do about read replicas, they might never send it.

> > Maybe it's possible to fix this by changing the restore procedure somehow?
> 
> Given the implications such a change would have, I'd prefer to first explore if we can find a different solution. I'd be happy to document that in the manual for others.

Not sure whether the observed behavior is with [`recovery_target_action = promote` ](https://www.postgresql.org/docs/current/runtime-config-wal.html#GUC-RECOVERY-TARGET-ACTION) already? If not, it might be worth exploring that.

Otherwise it would make sense to explore how `recovery_target_action = shutdown` works, i.e. when WAL is replayed (before shutdown or not?). If it's replayed before, then this could work, because it would not signal READY=1, yet, according to the postgres code. We'd just need to manually clean up the `recovery.signal` file.
