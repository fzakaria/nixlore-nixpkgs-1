From: "robryk" <robryk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Restic doesn't break stale locks
Date: Wed, 15 Nov 2023 22:13:14 +0000
Message-ID: <267690.c1813346272@nixpkgs.nixlore.dev>
In-Reply-To: <267690@nixpkgs.nixlore.dev>
References: <267690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/267690#issuecomment-1813346272
X-GitHub-Login: robryk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm~

I'm somewhat afraid of edge cases that can cause this to remove locks that belong to still-running operations (examples: deviating system clocks, PID namespaces or other mechanisms that prevent the other restic process that's running on the same machine from being seen). The [description](https://forum.restic.net/t/restic-unlock-automation/5511/6) of consequences of removing locks that are still in use makes me very wary of that issue, given that it can break _future_ backups.

It'd be much nicer if (given that restic will refresh the lock timestamp every 5 walltime minutes when running) there was a mode of `restic unlock` that waited for, say, 10 minutes and removed the lock only if it wasn't refreshed during that period.
