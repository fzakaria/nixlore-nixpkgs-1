From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] workflows/labels: add bottleneck for throttling
Date: Tue, 17 Jun 2025 16:08:12 +0000
Message-ID: <417512.c2980968600@nixpkgs.nixlore.dev>
In-Reply-To: <417512@nixpkgs.nixlore.dev>
References: <417512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417512#issuecomment-2980968600
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I know in some scenarios the graphql API can be more efficient, because you specify exactly what data you wish to recieve. I believe that's why it has a [separate](https://docs.github.com/en/graphql/overview/rate-limits-and-node-limits-for-the-graphql-api) ratelimit.

It can be a pain to figure out what the query should look like just from reading the [reference docs](https://docs.github.com/en/graphql/reference/queries), but at least the [explorer](https://docs.github.com/en/graphql/overview/explorer) has some sane auto-complete.

Another thing worth considering is whether GitHub Apps get any ratelimit separation. I believe they don't, since they count as being part of whatever "installation" they are installed and running on.

The Search API also has a [separate](https://docs.github.com/en/rest/search/search?apiVersion=2022-11-28#rate-limit) (albeit lower) ratelimit,[^1] and can be used either via [REST](https://docs.github.com/en/rest/search/search?apiVersion=2022-11-28#search-issues-and-pull-requests) or [graphql](https://docs.github.com/en/graphql/reference/queries#search).

I was actually wondering if using a search query would work for https://github.com/NixOS/nixpkgs/pull/417512#discussion_r2152249375, since you can specify [`updated`](https://docs.github.com/en/search-github/searching-on-github/searching-issues-and-pull-requests#search-by-when-an-issue-or-pull-request-was-created-or-last-updated) with a `>` or `>=`, E.g. `"repo:NixOS/nixpkgs AND type:pr AND state:open AND updated:>=2024-06-17T16:01:00"`

[^1]: At least the REST API does... The graphql search API may be treated as a normal graphql query; I'm unsure.
