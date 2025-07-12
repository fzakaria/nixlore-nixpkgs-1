From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/postgresql: implement auto-restart & rework dependencies of postgresql.target
Date: Sat, 12 Jul 2025 16:33:42 +0000
Message-ID: <424625.c3065838785@nixpkgs.nixlore.dev>
In-Reply-To: <424625@nixpkgs.nixlore.dev>
References: <424625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424625#issuecomment-3065838785
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > There's arguably a lot more to bikeshed about the timings, but I didn't think about these - and don't think that I have a strong opinion on them either.
> 
> Part of the idea is to document that we're (1) restarting postgresql automatically and (2) the timings involved, as well as the ways to influence this (TimeoutSec/RestartSec and that they directly influence StartLimitIntervalSec).
> 
> I'd like to have cleared up first if we think the behavior is sensible and also the defaults I'm using here.

The only experience I have with restart timeouts and related backoff scenarios is... that it tends to slow down recovering from an error for me (often that error is only temporary, maybe during a deployment). I normally don't really care much about never-ending restart loops in a case of failure, because... when the service is down, it doesn't matter whether the machine burns cycles to try the same thing over and over again. The service is *down*!

Now, this is different for stuff that connects to external services for sure. But restarting the local PostgreSQL instance? I wouldn't worry about it and just restart with minimal delay, immediately, as often as possible. Once the problem is fixed, I am up much quicker again.

But, YMMV and you probably have a lot more experience with different kinds of deployments, so there might be a good reason to do it anyway.

If I understand correctly, restarting will at some point stop entirely (after 5 tries) with these settings. I don't really like this at all, because it can bring the server into a state that requires manual intervention. For example startup could fail due to another service that needs to be fixed. Now, when I deploy to the machine again, I only deploy a change to that other service - so I *assume* that the counter for PostgreSQL is not reset. Even though retrying now makes perfect sense. So I would never set these like this myself.

Again, that doesn't mean that those couldn't be sensible defaults, though.
