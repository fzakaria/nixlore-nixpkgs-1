From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows/labels: label stale issues
Date: Tue, 01 Jul 2025 19:57:54 +0000
Message-ID: <419878.c3025330944@nixpkgs.nixlore.dev>
In-Reply-To: <419878@nixpkgs.nixlore.dev>
References: <419878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419878#issuecomment-3025330944
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> but even with issues alone, we would - we have more than 10k open issues right now.

It seems like GitHub's issue page itself is doing this via GraphQL and is able to "page" beyond 10k, even without cursor based pagination.

It doesn't seem to use the public API's graphql endpoint, though, but something internal.

> please use cursor based pagination (after/before)

Maybe we can make this work instead. Each response returns the `Link` header when going through pages. This looks like this:
```
< Link: <https://api.github.com/repositories/4542716/issues?page=100&per_page=100&after=Y3Vyc29yOnYyOpLPAAABjSs_gpjOfLjfEQ%3D%3D>; rel="next", <https://api.github.com/repositories/4542716/issues?page=98&per_page=100&before=Y3Vyc29yOnYyOpLPAAABjViMAbjOfZToUg%3D%3D>; rel="prev"
```
The "next" link has the required `after` parameter to make this work. This would also be what octokit uses if we were to paginate through 100+ pages at once with `github.paginate(...)`.

Since we're doing this across multiple runs.. we could just store this link as an artifact on the previous run. We are fetching information about that workflow run anyway, so get timing information about updated PRs. We could additionally fetch this artifact and continue pagination where we left off before.

This should also solve the "pagination will shift the result pages when an item is closed inbetween" problem, IIUC. At least that's how I understand cursor based pagination. I did a quick test and removed the `page=100` part from the next link, it still returns exactly the same result. Thus, it only depends on `after`, as expected.
