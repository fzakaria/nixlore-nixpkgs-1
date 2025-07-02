From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows/labels: label stale issues
Date: Wed, 02 Jul 2025 17:00:10 +0000
Message-ID: <419878.c3028596267@nixpkgs.nixlore.dev>
In-Reply-To: <419878@nixpkgs.nixlore.dev>
References: <419878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419878#issuecomment-3028596267
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In hindsight, wouldn't this also mean we don't need the `/search` request that gets the total issue count

Correct!

> I suppose what we want is to get the most recent scheduled run that has a "next-page-link"* artifact, in case the _actually_ most recent run failed for some reason.

Not every scheduled run will have an artifact - even without failure. That's the first run (either very first or after introducing this feature), but also every run that "hits the end". On the last page, you won't have a next link anymore, thus no artifact.

We already look at the most recent *successful* run anyway, so I based the artifact off of that. WIP in #421839.
