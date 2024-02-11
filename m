From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] glibc: 2.38-44 -> 2.39-5
Date: Sun, 11 Feb 2024 10:48:50 +0000
Message-ID: <287594.c1937557436@nixpkgs.nixlore.dev>
In-Reply-To: <287594@nixpkgs.nixlore.dev>
References: <287594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287594#issuecomment-1937557436
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Well, we're only at -2 here

This was not about the current state of course given that the release is only 11 days old.

The glibc with most patches on top was 2.35-224 according to https://www.nixhub.io/packages/glibc.
So I built the `tarball` on 6b70761ea8c896aff8994eb367d9526686501860:

* with `.patch.gz` it's 25628896 bytes according to stat.
* with `.patch` and `.patch.gz` (w/o `.patch.gz` I'd have to rebuild quite a bunch of stuff and we're only interested in the size, so I went for having both in the tarball) it's `25944372` bytes.

This is an increase of 1.2% in a very bad case (224 additional patches).

> I assume you'll prefer x86_64-linux for the jobset, right?

Yes. When we're sufficiently confident in x86_64-linux, we can probably do another eval (perhaps even aarch64-linux only) to see if there are big regressions (only built the stdenv there so far).

> For the jobset and doing comparisons, isn't it better to base the branch on some commit that's known to be relatively good? I see some commits there that are only present on staging so far.

Considering how far I got I assumed the rev to be sufficiently OK. But it's perhaps better for Hydra comparisons, so I guess I'll find a merge-base of staging{,-next}.
