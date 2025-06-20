From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] workflows/{check,reviewers}: don't run on staging-like PRs
Date: Fri, 20 Jun 2025 21:06:20 +0000
Message-ID: <418496.rc2159665430@nixpkgs.nixlore.dev>
In-Reply-To: <418496.rc2159570174@nixpkgs.nixlore.dev>
References: <418496@nixpkgs.nixlore.dev> <418496.rc2159570174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418496#discussion_r2159665430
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

Such a mapping probably makes sense. We will have to match it with *some* kind of rules, though, because those different types of branches also need different kinds of branch rulesets. In a way, the regex I put in here are kind of replicating the related branch rulesets' targets.

Also related is https://github.com/NixOS/org/issues/118#issuecomment-2927450796, where a categorization of branches has also been proposed.
