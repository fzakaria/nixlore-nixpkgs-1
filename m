From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] workflows/pr: preparation for required status checks
Date: Thu, 19 Jun 2025 20:04:30 +0000
Message-ID: <417957.rc2157597439@nixpkgs.nixlore.dev>
In-Reply-To: <417957.rc2156738639@nixpkgs.nixlore.dev>
References: <417957@nixpkgs.nixlore.dev> <417957.rc2156738639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417957#discussion_r2157597439
X-GitHub-Login: MattSturgeon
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

As discussed in https://github.com/NixOS/nixpkgs/pull/417957#discussion_r2156719053, I hadn't considered that the name had to be somewhat unique. I knew required status checks related to specific jobs, but I didn't realise they didn't know or care which workflow _ran_ a job with the specified name.

Therefore I agree, "ok", "success", etc are bad suggestions.

> * Should the name therefore somehow reflect that this is _only_ about GHA

I'm still unsure if this is needed. As noted in the other thread, the "integration" the check belongs to _is_ stored in the ruleset, so I assume a `GHA "foobar"` requirement wouldn't match against a `foobar` status check posted by another integration, like ofborg. I don't know how easily we can test this though?

> I think the name should work well for these cases:
> 
> * When looking at it from the Pull Request status check list.
> * When looking at it from the perspective of branch rulesets, in the configuration area.
> * When looking at it on the command line:

100%, however I think we'll need some compromise here. E.g. `PR / pr checks pass` is not ideal from the check list, because "pr" is repeated. However this may be a necessary evil, to satisfy the other points.



> Based on the above `pr workflow passes` or `pr workflow succeeds` as a name could work well. WDYT?

They seem reasonable.

More alternatives:
- `needed PR checks`
- `no PR failures`
- `PR checks pass`
- `checks pass on PR`
- `PR checked successfully`
- `checked PR successfully`
- `successfully checked PR`
- `success checking PR`
- `success testing PR`

Despite being long, I think `successfully checked PR` and `success checking PR` are my favorites (though I don't love _any_ option here).

`PR / successfully checked PR`
`remote: - Required status check "successfully checked PR" is expected.`

`PR / success checking PR`
`remote: - Required status check "success checking PR" is expected.`

> * "success (skipped)" is odd! :D

Frankly, all of these names are odd when suffixed with "(skipped)" :sob: 

`PR / successfully checked PR (skipped)`

`PR / success checking PR (skipped)`
