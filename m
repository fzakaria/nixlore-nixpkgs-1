From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] workflows/labels: manage stale & merge conflict labels
Date: Tue, 24 Jun 2025 10:00:31 +0000
Message-ID: <419481.c2999636104@nixpkgs.nixlore.dev>
In-Reply-To: <419481@nixpkgs.nixlore.dev>
References: <419481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419481#issuecomment-2999636104
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Sounds reasonable. I wonder how much overlap buffer we need for this to be reliable?

If we do the simple approach of just running two pages with 100 items, so overlap=100, then we should have much more than needed, I think.

In general, the effect of a merged PR is bigger the older the PR is, because it shifts more pages. But it's also much less likely for a PR that is really old to be merged. I'd say the effect is negligible for PRs in the stale-range. It only becomes relevant for more recent PRs. But those don't need to be marked stale - and they are also less likely to be merge-conflicted.

I'd say we try it without overlap at first, see how many API requests this burns, see whether anybody notices any strange effect for more recent PRs - and only if this is actually relevant, introduce some overlap.
