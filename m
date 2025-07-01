From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows/labels: label stale issues
Date: Tue, 01 Jul 2025 20:58:41 +0000
Message-ID: <419878.c3025497962@nixpkgs.nixlore.dev>
In-Reply-To: <419878@nixpkgs.nixlore.dev>
References: <419878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419878#issuecomment-3025497962
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Since we're doing this across multiple runs.. we could just store this link as an artifact on the previous run
>
> This should also solve the "pagination will shift the result pages when an item is closed inbetween" problem, IIUC. At least that's how I understand cursor based pagination.

I had a similar thought when we were discussing the problem previously.

In hindsight, wouldn't this also mean we don't need the `/search` request that gets the total issue count, since we don't need to divide it by 100 anymore?

I suppose what we want is to get the most recent scheduled run that has a "next-page-link"\* artifact, in case the _actually_ most recent run failed for some reason.

\* or whatever we end up calling the artifact; cursor, link, index, next, page...
