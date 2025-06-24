From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] workflows/labels: manage stale & merge conflict labels
Date: Tue, 24 Jun 2025 15:47:49 +0000
Message-ID: <419481.rc2164366538@nixpkgs.nixlore.dev>
In-Reply-To: <419481.rc2164200690@nixpkgs.nixlore.dev>
References: <419481@nixpkgs.nixlore.dev> <419481.rc2164200690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419481#discussion_r2164366538
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/labels.yml b/.github/workflows/labels.yml
> @@ -215,11 +215,28 @@ jobs:
> [...]
> +                      ...context.repo,
> +                      issue_number,
> +                      per_page: 100
> +                    }
> +                  ))
> +                  // We also ignore base_ref_force_pushed, which will not happen in nixpkgs, but
> +                  // is very useful for testing in forks.
> +                  .findLast(({ event }) => !['labeled', 'unlabeled', 'base_ref_force_pushed'].includes(event))

> committed

This event.. doesn't have *any* timestamp...

I wonder whether this will always occur with another event at the same time... or whether basic pushes can't be recognized at all this way..
