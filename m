From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] workflows/labels: label stale issues (reapply)
Date: Thu, 03 Jul 2025 11:06:33 +0000
Message-ID: <421839.rc2182505745@nixpkgs.nixlore.dev>
In-Reply-To: <421839.rc2180915271@nixpkgs.nixlore.dev>
References: <421839@nixpkgs.nixlore.dev> <421839.rc2180915271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421839#discussion_r2182505745
X-GitHub-Login: wolfgangwalther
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

> E.g. is a cursor a specific item in the result set, or something more abstract that represents progress through the results? If it is a specific item, what happens if that item gets moved to the start/end of the results before we've finished processing? If it is more abstract, does it remember the "state" (order) of the entire set at the time we initially sent the query?

I'm pretty sure it's basically an item ID. There's a bit on it here: https://stackoverflow.com/a/71588007

This mentions that the cursor also encodes sort order somehow, but that didn't really take an effect for me: I tried using the same cursor ID (as would happen with the current approach) and applying it to requests with different sort columns and directions - and the query returned a different PR every time. So the sort/order is indeed taken from the query parameters itself, but the cursor is still used.
