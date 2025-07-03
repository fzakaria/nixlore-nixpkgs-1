From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] workflows/labels: label stale issues (reapply)
Date: Thu, 03 Jul 2025 09:35:04 +0000
Message-ID: <421839.rc2182326656@nixpkgs.nixlore.dev>
In-Reply-To: <421839.rc2180915271@nixpkgs.nixlore.dev>
References: <421839@nixpkgs.nixlore.dev> <421839.rc2180915271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421839#discussion_r2182326656
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/labels.yml b/.github/workflows/labels.yml
> @@ -367,46 +367,69 @@ jobs:
> [...]
> +                  after: cursor
> +                })
> +
> +                // Regex taken from:
> +                // https://github.com/octokit/plugin-paginate-rest.js/blob/8e5da25f975d2f31dda6b8b588d71f2c768a8df2/src/iterator.ts#L39-L41
> +                const next = ((allItems.headers.link ?? '').match(/<([^<>]+)>;\s*rel="next"/) ?? [])[1]
> +                if (next) {
> +                  cursor = new URL(next).searchParams.get('after')

> The problem is also that we need defaults for when there is no "next" URL. This means we still need to peek into those query parameters to see which are set and which are not.

I don't think that's entirely accurate; we'd only need to know whether the artifact exists or not. We shouldn't need to know which specific parameters are set, as GitHub should be giving us a _complete_ URL for the next page, continuing the same query we've already started.

The only time it'd make sense to validate the "next" query params is if we've _changed_ what our query looks like and want to check if the last query (that these "next" params came from) is using the old query or the new one.
