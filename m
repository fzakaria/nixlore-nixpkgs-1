From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/postgresql: implement auto-restart & rework dependencies of postgresql.target
Date: Sat, 12 Jul 2025 16:16:32 +0000
Message-ID: <424625.c3065777222@nixpkgs.nixlore.dev>
In-Reply-To: <424625@nixpkgs.nixlore.dev>
References: <424625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424625#issuecomment-3065777222
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The first seems like it has no downsides, at least you didn't mention any. Are there?

None that I'm aware of.
The correct ordering (and starting/stopping) is tested in the scenarios outlined in the commit message / OP.

> There's arguably a lot more to bikeshed about the timings, but I didn't think about these - and don't think that I have a strong opinion on them either.

Part of the idea is to document that we're (1) restarting postgresql automatically and (2) the timings involved, as well as the ways to influence this (TimeoutSec/RestartSec and that they directly influence StartLimitIntervalSec).

I'd like to have cleared up first if we think the behavior is sensible and also the defaults I'm using here.

> the fix regarding bindsTo

I'd like to give people a chance to sanity-check my approach and see if there's something I missed.
