From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] workflows/check-cherry-picks: post review comments
Date: Fri, 30 May 2025 19:37:40 +0000
Message-ID: <412068.rc2116525682@nixpkgs.nixlore.dev>
In-Reply-To: <412068.rc2116513675@nixpkgs.nixlore.dev>
References: <412068@nixpkgs.nixlore.dev> <412068.rc2116513675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412068#discussion_r2116525682
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/check-cherry-picks.sh b/ci/check-cherry-picks.sh
> @@ -75,23 +101,27 @@ while read -r new_commit_sha ; do
> [...]
> -          echo "Difference between $new_commit_sha and original $original_commit_sha may warrant inspection:"
> +          log success "$original_commit_sha present in branch $picked_branch"
> +          endgroup
> +          log warning "Difference between $new_commit_sha and original $original_commit_sha may warrant inspection."
>  
> -          $range_diff_common --color
> +          # First line contains commit SHAs, which we already printed.
> +          $range_diff_common --color | tail -n +2

> You can look it up here: [Mic92/nixpkgs-review#491 (files)](https://github.com/Mic92/nixpkgs-review/pull/491/files)

> ```py
> # https://github.com/orgs/community/discussions/27190
> MAX_GITHUB_COMMENT_LENGTH = 65536
> ```

Can we use `wc` to test whether to include the diff in the comment or not, but still print it to the CI logs regardless?

> Should we handle this here or let it fail instead?

It's probably not the end of the world if it fails, since that'd make the CI job fail and also block the PR. At least until requiring status checks befor merge.

But it's not the ideal DX.

> So I'd say, we let it fail for now and see where that goes?

I think it's reasonable to be left for followup work, maybe highlight it as a TODO comment and/or a note on the PR description?
