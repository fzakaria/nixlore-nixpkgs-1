From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] workflows/labels: label stale issues (reapply)
Date: Thu, 03 Jul 2025 11:22:46 +0000
Message-ID: <421839.rc2182536140@nixpkgs.nixlore.dev>
In-Reply-To: <421839.rc2180915271@nixpkgs.nixlore.dev>
References: <421839@nixpkgs.nixlore.dev> <421839.rc2180915271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421839#discussion_r2182536140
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

> I'm pretty sure it's basically an item ID. There's a bit on it here: [stackoverflow.com/a/71588007](https://stackoverflow.com/a/71588007)

> A composite cursor containing the sorted property and the id. This is either a length-prefixed ordinal number or two bytes plus a string or ISO date string followed by the length-prefixed id.

That sounds more like a "index in list" or "position in time", depending on which of the three cursor formats are used.

So I would expect cursors to have **undefined behaviour**\* when used on a mismatched query.

_\*Usually this'd be a fairly arbitrary place within the results. For a similar query it'd probably be a similar position, I guess._

---

> This could be done with `github.request(...)`, but I think I would need to construct and pass the right headers (token etc.) myself then.

Looking [here](https://github.com/actions/github-script/blob/f28e40c7f34bde8b3046d885e986cb6290c5673b/src/main.ts#L56), I notice that the `github` object we use is an octokit instance, hydrated with the provided token. This sounds like they are using [`request.defaults`](https://github.com/octokit/request.js/#authentication) internally to set the default for `headers.authorization`.

---

> If we ever change the parameters we give to `listForRepo`

Ideally we would encode this into the artifact name. Either by versioning the artifact name, or by suffixing it with a short hash of the parameters we pass. With an approach like this, we guarantee that we only use the artifact if it relates to our current query.

---

On reflection, my preference is now something like this:

```js
const params = {/* ... */}
const paramHash = "TODO"
const artifactName = `next-page-link-{paramHash}`
//...
const next = await readFile(path.resolve(downloadPath, artifactName), 'utf-8')
//...
const allItems = (next)
  ? await github.request(next)
  : await github.rest.issues.listForRepo(params)
)
```

---

> I'd rather use the existing octokit methods for that endpoint, though.
> Let's try it once more!

Sure, we can always improve on it as time goes on! And I don't see any major issues.

Apologies for typing out so much; it helps me to wrap _my_ head around it too... :see_no_evil:
