From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] workflows/labels: add bottleneck for throttling
Date: Tue, 17 Jun 2025 16:19:51 +0000
Message-ID: <417512.c2981008317@nixpkgs.nixlore.dev>
In-Reply-To: <417512@nixpkgs.nixlore.dev>
References: <417512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417512#issuecomment-2981008317
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I was actually wondering if using a search query would work for [#417512 (comment)](https://github.com/NixOS/nixpkgs/pull/417512#discussion_r2152249375), since you can specify [`updated`](https://docs.github.com/en/search-github/searching-on-github/searching-issues-and-pull-requests#search-by-when-an-issue-or-pull-request-was-created-or-last-updated) with a `>` or `>=`, E.g. `"repo:NixOS/nixpkgs AND type:pr AND state:open AND updated:>=2024-06-17T16:01:00"`

Yes, that could work. We'd need the search endpoint for search for stale PRs as well, if we want to implement that label. I can find this about the rate limit for searches:

> For authenticated requests, you can make up to 30 requests per minute for all search endpoints except for the Search code endpoint.

That's another 1800 search requests we can make per hour. If we need to, maybe we can replace this with a search, too:

https://github.com/NixOS/nixpkgs/blob/66f4e33f513cdc1798a8d015e2927459e743eecb/ci/request-reviews/request-reviewers.sh#L61-L69

This is the part that makes a request for each maintainer when requesting reviewers, which runs quite often I think...
