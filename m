From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] workflows/pr: preparation for required status checks
Date: Thu, 19 Jun 2025 18:15:20 +0000
Message-ID: <417957.rc2157483979@nixpkgs.nixlore.dev>
In-Reply-To: <417957.rc2156738639@nixpkgs.nixlore.dev>
References: <417957@nixpkgs.nixlore.dev> <417957.rc2156738639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417957#discussion_r2157483979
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

Yeah, so part of the reason why I went with "required to merge" as a rather long name was.. because I'm not 100% sure about the matching rules there (see other comment on how confusing they are!). So **if** the rules have some kind of "partial" match.. then I wouldn't want a name like "ok", because that could accidentally match.

It could also accidentally match, however, if the full name matches. I can easily see someone writing a workflow where they put a job "success" in there.. without realizing this would hit this rule as well.

But maybe none of that applies.

> But worth getting more nit-picky over the name now, before we hardcode it into our ruleset!

100%!

I think the name should work well for these cases:
- When looking at it from the Pull Request status check list.
- When looking at it from the perspective of branch rulesets, in the configuration area.
- When looking at it on the command line:
  ```
  remote: - Required status check "required to merge" is expected.
  ```

A few thoughts:
- This job only covers the GitHub Actions PR workflow - it does not cover any OfBorg or possibly other CI. I can imagine a future, where we might set up *another* required status check, e.g. for OfBorg. Should the name therefore somehow reflect that this is *only* about GHA?
- It probably doesn't need the word "required", because all 3 cases display it additionally as well.
- "success (skipped)" is odd! :D
- It should not contain any of the "needs" in the name (I was tempted to try something like "check-lint-eval-build" to signal "something" to the CLI). Otherwise updating will be hard or the name outdated quickly.

Based on the above `pr workflow passes` or `pr workflow succeeds` as a name could work well. WDYT?
