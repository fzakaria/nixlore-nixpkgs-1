From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/postgresql: move postStart into separate unit
Date: Sat, 10 May 2025 07:24:25 +0000
Message-ID: <403645.c2868574303@nixpkgs.nixlore.dev>
In-Reply-To: <403645@nixpkgs.nixlore.dev>
References: <403645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403645#issuecomment-2868574303
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Given that this is a change that will potentially require downstream users to adjust, I'm wondering whether we should wait for branch-off or not. On the one side this reduces risk, because there is not much time to test it outside nixpkgs between now and the release. On the other side, this would mean that recovery would stay broken in many cases for the 25.05 cycle.

Hmm now that you say it: I think we've accumulated quite a few changes already and we're pretty close to branch-off, so it may make sense to delay this to 25.11.

The issue is absolutely valid, but I don't see a sufficiently strong demand to fast-track this now. Also, I'd expect most setups exceeding a given size to have a dedicated DB host, so the problem of other units being started too early is not too common there.

So yeah, the release-notes bullet-point needs to wait until branch-off ;-)
