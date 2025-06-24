From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] workflows/labels: manage stale & merge conflict labels
Date: Tue, 24 Jun 2025 14:16:54 +0000
Message-ID: <419481.rc2164154450@nixpkgs.nixlore.dev>
In-Reply-To: <419481.patch.36e9fe9e7d85@nixpkgs.nixlore.dev>
References: <419481@nixpkgs.nixlore.dev> <419481.patch.36e9fe9e7d85@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419481#discussion_r2164154450
X-GitHub-Login: MattSturgeon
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

> Uh, there's a bigger problem here:
> 
> ```
> Error: Unhandled error: HttpError: Only the first 1000 search results are available
> ```
> 
> I don't see a quick fix (if at all) for that, so reverting now...

Thinking about it, `allItems` doesn't need to use the `search/issues` endpoint, because the query is effectively "all open pull requests". We can get that from the list pull requests endpoint, as we were doing before. IIUC, this will resolve our pagination edge-cases since we'd also get _closed_ pull requests?

It seems unlikely that the "recently updated" (`updatedItems`) will match over 1000 items, but we could just handle that edge-case with a try-catch? Maybe this could happen if we update a lot of PRs after changing some labelling rules.
