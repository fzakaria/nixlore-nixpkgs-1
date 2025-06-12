From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ci/treefmt: add yamlfmt
Date: Thu, 12 Jun 2025 12:50:42 +0000
Message-ID: <416115.rc2142658612@nixpkgs.nixlore.dev>
In-Reply-To: <416115.patch.8ec23df6f6c8@nixpkgs.nixlore.dev>
References: <416115@nixpkgs.nixlore.dev> <416115.patch.8ec23df6f6c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416115#discussion_r2142658612
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/actions/get-merge-commit/action.yml b/.github/actions/get-merge-commit/action.yml
> @@ -72,10 +72,10 @@ runs:
> [...]
>  
> +    - if: inputs.merged-as-untrusted && steps.commits.outputs.mergedSha
>        # Would be great to do the checkouts in git worktrees of the existing spare checkout instead,
>        # but Nix is broken with them:
>        # https://github.com/NixOS/nix/issues/6073
> -    - if: inputs.merged-as-untrusted && steps.commits.outputs.mergedSha
>        uses: actions/checkout@11bd71901bbe5b1630ceea73d27597364c9af683 # v4.2.2
>        with:

This moves the comment *into* the step, otherwise it would be treated as part of the previous step and be indented wrong.
