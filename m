From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] workflows/labels: label stale issues (reapply)
Date: Wed, 02 Jul 2025 20:27:39 +0000
Message-ID: <421839.rc2180915271@nixpkgs.nixlore.dev>
In-Reply-To: <421839.patch.06a88df6207a@nixpkgs.nixlore.dev>
References: <421839@nixpkgs.nixlore.dev> <421839.patch.06a88df6207a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421839#discussion_r2180915271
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

GitHub are very explicit in their REST API docs that clients should __not__ parse URLs returned from endpoints.

Is it not possible to store the whole URL and supply that to the `allItems` query? I guess it'd be something like:

```js
const allItems = await ((next)
  ? github.rest.someFunctionToUseAURLExplicitly(next)
  : github.rest.issues.listForRepo({
    // existing parameters ...
  })
)
```

If not, I think this is fine; it _should_ be safe to assume that the "next" link will always contain an `after` cursor query-param all the while the `issues.listForRepo` endpoint _expects_ an `after` cursor parameter.

I guess it is still possible that this would break if github ever decide to add _additional_ context parameters to these links, if so, we could consider storing _all_ query parameters in the workflow artifact and passing them all to `issues.listForRepo`?

I.e. get all the params:
```js
params = Object.fromEntries(new URL(next).searchParams.entries())
```

And store as a JSON artifact. Then _spread_ those params into our query in the next workflow run.

I think this is a reasonable compromise between "not parsing the URL" and "using the JS binding for the endpoint"? We're still assuming the URL domain/path/etc is what we expect, but making no assumptions about the query string.
