From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Postgres service module blocks WAL restoration
Date: Sun, 27 Oct 2024 10:48:38 +0000
Message-ID: <346886.c2439964175@nixpkgs.nixlore.dev>
In-Reply-To: <346886@nixpkgs.nixlore.dev>
References: <346886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/346886#issuecomment-2439964175
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> and if we are still replaying, then issue READY=0 somehow? ...

Hmm, if this even possible? :thinking: 
Would be interesting to see what implications this has on timeouts and dependencies.

> We could also think about removing those three lines via patch:

Can you elaborate?
READY=1 can only be sent from `ExecStart`, not the post-hook so just removing it without any further action would just time out systemd on startup.

> Maybe it's possible to fix this by changing the restore procedure somehow?

Given the implications such a change would have, I'd prefer to first explore if we can find a different solution. I'd be happy to document that in the manual for others.
