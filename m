From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] workflows/labels: label stale issues (reapply)
Date: Thu, 03 Jul 2025 09:29:26 +0000
Message-ID: <421839.rc2182315292@nixpkgs.nixlore.dev>
In-Reply-To: <421839.rc2180915271@nixpkgs.nixlore.dev>
References: <421839@nixpkgs.nixlore.dev> <421839.rc2180915271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421839#discussion_r2182315292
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

> If we ever change the parameters we give to `listForRepo` [...]
> 
> With the current approach of only extracting the cursor, the changes would take effect immediately.

This is something I was thinking about too. It made me curious how tightly coupled the cursor is to the other parameters.

E.g. is a cursor a specific item in the result set, or something more abstract that represents progress through the results? If it is a specific item, what happens if that item gets moved to the start/end of the results before we've finished processing? If it is more abstract, does it remember the "state" (order) of the entire set at the time we initially sent the query?

Either way, it also begs the question of whether it makes sense to use a cursor that came from a different query, if we later change our search query. If the cursor just represents a specific result item, and is valid for any query that includes that item, then I think it's fine.

I think the graphql docs explained GitHub's approach to cursor-based pagination best: https://docs.github.com/en/graphql/guides/using-pagination-in-the-graphql-api

EDIT: for comparison, `link` headers are documented here: https://docs.github.com/en/rest/using-the-rest-api/using-pagination-in-the-rest-api?apiVersion=2022-11-28#using-link-headers

> The cursor represents a specific position in the data set

But I'm still not entirely clear how this works with a mutating data set...

Notice they say "position" in the data set, **not** "item", "element", or "result". This could be a subtle difference, or it could just be confusing terminology.

> Thus, I'd rather keep that as-is.

SGTM
