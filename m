From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] workflows/{check,reviewers}: don't run on staging-like PRs
Date: Sat, 21 Jun 2025 17:07:17 +0000
Message-ID: <418496.rc2160087426@nixpkgs.nixlore.dev>
In-Reply-To: <418496.rc2159570174@nixpkgs.nixlore.dev>
References: <418496@nixpkgs.nixlore.dev> <418496.rc2159570174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418496#discussion_r2160087426
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/pr.yml b/.github/workflows/pr.yml
> @@ -39,12 +41,36 @@ jobs:
> [...]
> +            core.info('base types: ' + base)
> +
> +            const head = Object.entries({
> +              development: context.payload.pull_request.head.repo.full_name == 'NixOS/nixpkgs' &&
> +                /^staging-next|^haskell-updates$|^python-updates$/.test(context.payload.pull_request.head.ref)
> +            }).filter(([k,v]) => v).map(([k,v]) => k).join(',')
> +            core.setOutput('head', head)
> +            core.info('head types: ' + head)

> I'm think long-term this will be easier to maintain if extracted into a separate "branch names map" data file (yaml, toml, etc).

I went with a `.js` file instead, which can be run standalone to test, but also imported in the action. It needs a bit of code, otherwise it would become *very* repetitive and rather hard to maintain a file where all branches are listed 1-by-1.

It's a bit more code than before, but the additional code is in code that can be run locally. This makes it much more maintainable than the previous approach, that had so much logic in the workflow file directly, which is always hard to debug.
