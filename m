From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] workflows/labels: manage stale & merge conflict labels
Date: Tue, 24 Jun 2025 11:35:47 +0000
Message-ID: <419481.rc2163720852@nixpkgs.nixlore.dev>
In-Reply-To: <419481.patch.36e9fe9e7d85@nixpkgs.nixlore.dev>
References: <419481@nixpkgs.nixlore.dev> <419481.patch.36e9fe9e7d85@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419481#discussion_r2163720852
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/labels.yml b/.github/workflows/labels.yml
> @@ -301,9 +287,35 @@ jobs:
> [...]
> +                ...allOptions,
> +                per_page: 100,
> +                // We iterate through pages of 100 items across scheduled runs. With currently ~7000 open PRs and
> +                // up to 6*24=144 scheduled runs per day, we hit every PR twice each day.
> +                page: total_runs % Math.ceil(total_pulls / 100)
> +              })).data.items
> +
> +              const items = [].concat(updatedItems, allItems)

I agree, this would be a good place to de-duplicate by `item.number`.
