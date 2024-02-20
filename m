From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Investigate failing PR check (check-by-name)
Date: Tue, 20 Feb 2024 06:11:23 +0000
Message-ID: <289649.c1953549132@nixpkgs.nixlore.dev>
In-Reply-To: <289649@nixpkgs.nixlore.dev>
References: <289649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/289649#issuecomment-1953549132
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We should make sure that we never get to such a state in the first place,

You have enabled the red checks before having data whether all the corner cases behave like you would expect. This was a mistake. By now, I am not sure you can quickly give a summary of what should be done in each corner case (via general rules, not by looking at a specific case) — and I am sure nobody else can. So I think at least «not caused by the local PR» problems should be gray. From all the writing, the problems are per-top-level-attribute anyway, so if the list of problematic attributes has not changed…

> you risk breaking it even more!

Sorry, but for check-by-name I am not buying this logic.

The hard part is basically figuring out and telling everyone what to do in the newly discovered non-obvious corner case. Fixing the things is supposed to be a zero-rebuild (ofborg checks this!) moving files around, moving a few easy cases around doesn't really add that much to it.

And, really — «This can make some security fixes more complicated to get right» was _not_ a discussed drawback in the accepted RFC, so reducing the amount of security fixes reverted for trivial naming reasons is _not_ less important than being slightly closer to the full migration while nobody is even sure the tooling is currently correct. Gray for «probably not your fault» failures encourages fix-forward.
