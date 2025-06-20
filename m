From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] workflows/{check,reviewers}: don't run on staging-like PRs
Date: Fri, 20 Jun 2025 19:39:22 +0000
Message-ID: <418496.rc2159570174@nixpkgs.nixlore.dev>
In-Reply-To: <418496.patch.a3ce5970e073@nixpkgs.nixlore.dev>
References: <418496@nixpkgs.nixlore.dev> <418496.patch.a3ce5970e073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418496#discussion_r2159570174
X-GitHub-Login: MattSturgeon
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

I'm think long-term this will be easier to maintain if extracted into a separate "branch names map" data file (yaml, toml, etc).

That way, the branch type map can be maintained separately from the actual workflow logic. Similar principal to the `labeler.yml` files.

We already do a sparse checkout in this job, so it shouldn't be a problem to also grab an extra mapping file?
