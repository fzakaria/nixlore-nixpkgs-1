From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] workflows/labels: manage stale & merge conflict labels
Date: Tue, 24 Jun 2025 17:59:26 +0000
Message-ID: <419481.rc2164597284@nixpkgs.nixlore.dev>
In-Reply-To: <419481.rc2164154450@nixpkgs.nixlore.dev>
References: <419481@nixpkgs.nixlore.dev> <419481.rc2164154450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419481#discussion_r2164597284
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

> this can't happen

As in the error can't occur, because `.paginate` will know it is on the last page?
