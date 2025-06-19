From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] workflows/pr: preparation for required status checks
Date: Thu, 19 Jun 2025 18:24:31 +0000
Message-ID: <417957.rc2157492982@nixpkgs.nixlore.dev>
In-Reply-To: <417957.rc2156719053@nixpkgs.nixlore.dev>
References: <417957@nixpkgs.nixlore.dev> <417957.rc2156719053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417957#discussion_r2157492982
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/pr.yml b/.github/workflows/pr.yml
> @@ -27,21 +48,68 @@ jobs:
> [...]
> +    # If you need to add or remove jobs from the list of required status checks, modify this list.
> +    needs:
> +      - check
> +      - lint
> +      - eval
> +      - build
> +    # WARNING: Do NOT change the name of this job, otherwise branch protection rules
> +    # will not catch it anymore. This will prevent all Pull Requests from merging.

> Are you saying that if you had two jobs with the same name in different workflows, then either of them would satisfy the ruleset if it passed?
> 
> E.g. if a PR had the status checks `PR / ok` and `Workflow from fork / ok`, then if **either** passes, then a ruleset for _"require `PR / ok`"_ would be satisfied?

Yes, that's exactly the case!

I didn't try the interesting case of "create a new simple pull_request workflow with a single job with this name" case - but I'm pretty sure it would make the PR pass as well. Required status checks are *not* a protection against people who *want* to work around them, I think.
