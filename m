From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] workflows/labels: manage stale & merge conflict labels
Date: Tue, 24 Jun 2025 14:33:25 +0000
Message-ID: <419481.rc2164193600@nixpkgs.nixlore.dev>
In-Reply-To: <419481.rc2164154450@nixpkgs.nixlore.dev>
References: <419481@nixpkgs.nixlore.dev> <419481.rc2164154450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419481#discussion_r2164193600
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/labels.yml b/.github/workflows/labels.yml
> @@ -232,81 +193,187 @@ jobs:
> [...]
> +                // We might not hit every PR on one iteration, because the pages will shift slightly when
> +                // PRs are closed or merged. We assume this to be OK on the bigger scale, because a PR which was
> +                // missed once, would have to move through the whole page to be missed again. This is very unlikely,
> +                // so it should certainly be hit on the next iteration.
> +                // TODO: Evaluate after a while, whether the above holds still true and potentially implement
> +                // an overlap between runs.
> +                page: total_runs % Math.ceil(total_pulls / 100)
> +              })).data.items

> Thinking about it, `allItems` doesn't need to use the `search/issues` endpoint, because the query is effectively "all open pull requests". We can get that from the list pull requests endpoint, as we were doing before. IIUC, this will resolve our pagination edge-cases since we'd also get _closed_ pull requests?

Local testing seems to confirm this - I can request pages 11+ via the list endpoint.

We can get closed PRs in both cases, with search and list. The default for list is only open PRs, too, though:

https://docs.github.com/en/rest/pulls/pulls?apiVersion=2022-11-28#list-pull-requests

I don't think we'd want to change that, because otherwise we'd need to go through many pages to actually find PRs to work on.
