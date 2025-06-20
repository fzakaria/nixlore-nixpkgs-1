From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] workflows/pr: preparation for required status checks
Date: Fri, 20 Jun 2025 07:02:28 +0000
Message-ID: <417957.rc2158205074@nixpkgs.nixlore.dev>
In-Reply-To: <417957.rc2156738639@nixpkgs.nixlore.dev>
References: <417957@nixpkgs.nixlore.dev> <417957.rc2156738639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417957#discussion_r2158205074
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/pr.yml b/.github/workflows/pr.yml
> @@ -27,21 +48,68 @@ jobs:
> [...]
> +    needs:
> +      - check
> +      - lint
> +      - eval
> +      - build
> +    # WARNING: Do NOT change the name of this job, otherwise branch protection rules
> +    # will not catch it anymore. This will prevent all Pull Requests from merging.
> +    name: required to merge

I'll make a call here and use the suggested `no PR failures`. I like it, because:
- It has `PR` in it, which can easily be understood as 'nothing starting with "PR /" fails', also from the CLI.
- It will allow it to easily do something similar as in `no OfBorg failures`, if we ever want to.
- It doesn't focus on the "success" to much, which fits nicely with the fact that two to "Check" jobs are actually *skipped* most of the time - and that's fine. It's only a problem when they *fail*.
- It matches the actual logic of the job very much, because that's exactly what the `if` condition does.
- It avoids all terms of "check", which we already have a workflow named like and *could* be confusing.
- It also avoids "test", which could be another workflow named, in theory, in the series of Check, Lint, Eval, Build.
