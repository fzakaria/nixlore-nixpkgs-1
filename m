From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows: cancel running jobs on pull request updates
Date: Sat, 31 May 2025 13:51:41 +0000
Message-ID: <412608.rc2117872004@nixpkgs.nixlore.dev>
In-Reply-To: <412608.rc2117854240@nixpkgs.nixlore.dev>
References: <412608@nixpkgs.nixlore.dev> <412608.rc2117854240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412608#discussion_r2117872004
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/reviewers.yml b/.github/workflows/reviewers.yml
> @@ -10,6 +10,15 @@ on:
>    pull_request_target:
>      types: [ready_for_review]
>    workflow_call:
> +    inputs:
> +      caller:

Nope, I added a line for it in `.github/workflows/eval.yml`.

We need the caller here, otherwise we'd cancel the the job that runs after undrafting when starting the one after main eval finishes. The latter still thinks the PR is in draft, though, so would run in dry mode and not request reviewers. Thus we need to make sure that **both** reviewer jobs run for sure.
