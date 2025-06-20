From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] workflows/pr: preparation for required status checks
Date: Fri, 20 Jun 2025 10:33:25 +0000
Message-ID: <417957.rc2158631270@nixpkgs.nixlore.dev>
In-Reply-To: <417957.patch.caf4ced10048@nixpkgs.nixlore.dev>
References: <417957@nixpkgs.nixlore.dev> <417957.patch.caf4ced10048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417957#discussion_r2158631270
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/pr.yml b/.github/workflows/pr.yml
> @@ -27,21 +48,67 @@ jobs:
> [...]
> +    # WARNING:
> +    # Do NOT change the name of this job, otherwise the rule will not catch it anymore.
> +    # This would prevent all PRs from merging.
> +    name: no PR failures
> +    if: ${{ failure() }}
> +    runs-on: ubuntu-24.04-arm
> +    steps:
> +      - run: exit 1

I assume, before merging, we should confirm in https://github.com/NixOS/org/issues/130 that we are definitely planning to enable required status checks at some point?

I can't see why we _wouldn't_ want to... But if the proposal was blocked for any reason, then we wouldn't need to merge this job.

---

Alternatively, we could merge it optimistically so that we can see it working in production.

Once we've proven the CI is working, it will be easier to argue in favour of requiring it.

With this approach, we can still remove the job later if the proposal is blocked or we change our minds (for whatever reason).
