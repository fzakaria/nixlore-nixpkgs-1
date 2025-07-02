From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] workflows/labels: label stale issues (reapply)
Date: Wed, 02 Jul 2025 19:24:12 +0000
Message-ID: <421839.rc2180817795@nixpkgs.nixlore.dev>
In-Reply-To: <421839.patch.06a88df6207a@nixpkgs.nixlore.dev>
References: <421839@nixpkgs.nixlore.dev> <421839.patch.06a88df6207a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421839#discussion_r2180817795
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/labels.yml b/.github/workflows/labels.yml
> @@ -358,50 +367,77 @@ jobs:
> [...]
> -                  page: (total_runs % Math.ceil(total_pulls / 100)) + 1
> -                })).data
> +                  after: cursor
> +                })
> +
> +                // Regex taken from:
> +                // https://github.com/octokit/plugin-paginate-rest.js/blob/8e5da25f975d2f31dda6b8b588d71f2c768a8df2/src/iterator.ts#L39-L41
> +                const next = new URL(((allItems.headers.link ?? '').match(/<([^<>]+)>;\s*rel="next"/) ?? [])[1])

Note to myself after a few more runs in my fork: This fails when there is no "next" url, because it becomes `new URL(undefined)`. Will have to do that in two steps.
