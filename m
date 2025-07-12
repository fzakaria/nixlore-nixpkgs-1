From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/postgresql: implement auto-restart & rework dependencies of postgresql.target
Date: Sat, 12 Jul 2025 17:52:16 +0000
Message-ID: <424625.c3065911252@nixpkgs.nixlore.dev>
In-Reply-To: <424625@nixpkgs.nixlore.dev>
References: <424625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424625#issuecomment-3065911252
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Now, this is different for stuff that connects to external services for sure. But restarting the local PostgreSQL instance? I wouldn't worry about it and just restart with minimal delay, immediately, as often as possible. Once the problem is fixed, I am up much quicker again.

Yeah, that's fair. I added this to understand the timings of when which steps are being scheduled. But it's probably reasonable to not keep this.

> If I understand correctly, restarting will at some point stop entirely (after 5 tries) with these settings. I don't really like this at all, because it can bring the server into a state that requires manual intervention

My reasoning is: if it doesn't come up after several attempts (five or whatever number we agree on), it's likely to be entirely broken or -- if that's normal -- I think it's reasonable to expect operators to adjust the settings then.

I think, at some point endless retry-loops serve no real value anymore, but are actually harmful: I've seen a bunch of monitoring tools now that fail to detect that a unit is failed if it's restarting right again and thus hanging in the 'starting' state. In one instance, other monitoring should've caught a service being defunct, but didn't (for other reasons) and the "failsafe" (getting an alert when the service failed) didn't either because the service was stuck in a restart loop.

Hence, my reasoning is to let things fail after a to be defined amount of start attempts. Manual intervention is probably needed anyways at this point.
