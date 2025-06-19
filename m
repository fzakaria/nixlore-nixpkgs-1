From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] workflows/pr: preparation for required status checks
Date: Thu, 19 Jun 2025 18:38:15 +0000
Message-ID: <417957.rc2157506009@nixpkgs.nixlore.dev>
In-Reply-To: <417957.rc2156719053@nixpkgs.nixlore.dev>
References: <417957@nixpkgs.nixlore.dev> <417957.rc2156719053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417957#discussion_r2157506009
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

When I've used the UI in the past, I've noticed a difference in behaviour based on whether matching checks have run in the past.

E.g. when we setup nixvim's rulesets, I tried adding `buildbot-build` on a test repo, which showed as a "pattern match", but when doing it on the actual nixvim repo it showed as a tick box with the actual status checks logo (etc).

A similar example with my personal config, I added a ruleset requiring my `Check / Success` job. Before the job existed in the workflow file, it showed up as typing a pattern. But once I added the job it was a proper tick box, that showed the workflow and job name.

This UX leads me to suspect it is actually the workflow filename and job id that are tracked in the ruleset, but I'm unsure. It could also just be a fancy UI that misrepresents the data?

Is your understanding based on docs? Experience testing? Prior real world usage?
