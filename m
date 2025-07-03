From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] workflows/labels: label stale issues (reapply)
Date: Thu, 03 Jul 2025 07:57:19 +0000
Message-ID: <421839.rc2182122165@nixpkgs.nixlore.dev>
In-Reply-To: <421839.rc2180915271@nixpkgs.nixlore.dev>
References: <421839@nixpkgs.nixlore.dev> <421839.rc2180915271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421839#discussion_r2182122165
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

> Is it not possible to store the whole URL and supply that to the `allItems` query? I guess it'd be something like:

This could be done with `github.request(...)`, but I think I would need to construct and pass the right headers (token etc.) myself then. I'd rather use the existing octokit methods for that endpoint, though.

> If not, I think this is fine; it _should_ be safe to assume that the "next" link will always contain an `after` cursor query-param all the while the `issues.listForRepo` endpoint _expects_ an `after` cursor parameter.

Yeah, I think this is solid reasoning. If they expect this parameter and return an error about it when not used, then we should be able to assume the parameter is given on that link, too.

If that ever changes, what we really want is, to have an error thrown instead of a silent failure. And I think that should be the case here - if the name of `after` is changed, the request will eventually fail with the same error we got before about cursor pagination. So this should be OK.

> I guess it is still possible that this would break if github ever decide to add _additional_ context parameters to these links, if so, we could consider storing _all_ query parameters in the workflow artifact and passing them all to `issues.listForRepo`?

The problem is also that we need defaults for when there is no "next" URL. This means we still need to peek into those query parameters to see which are set and which are not.

Also, there is one more thing to consider: **If** we ever change the parameters we give to `listForRepo`, this would introduce a lengthy delay until they take effect. We'd keep re-using the parameters from the stored URL, instead of the new URL, until there is no next link anymore. Only at this time, we'd fall back to the default.

With the current approach of only extracting the cursor, the changes would take effect immediately.

Thus, I'd rather keep that as-is.
