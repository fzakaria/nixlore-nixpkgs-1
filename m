From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] workflows/pr: preparation for required status checks
Date: Thu, 19 Jun 2025 18:16:33 +0000
Message-ID: <417957.rc2157485059@nixpkgs.nixlore.dev>
In-Reply-To: <417957.rc2156719053@nixpkgs.nixlore.dev>
References: <417957@nixpkgs.nixlore.dev> <417957.rc2156719053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417957#discussion_r2157485059
X-GitHub-Login: MattSturgeon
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

Ah, I think I'd misinterpreted this...

My understanding was that the "check" you select in the "required status checks" menu referred to a specific job of a specific workflow.

Are you saying that if you had two jobs with the same name in different workflows, then either of them would satisfy the ruleset if it passed?

E.g. if a PR had the status checks `PR / ok` and `Workflow from fork / ok`, then if **either** passes, then a ruleset for _"require `PR / ok`"_ would be satisfied?
