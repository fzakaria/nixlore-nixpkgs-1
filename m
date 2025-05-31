From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] workflows/check-cherry-picks: post review comments
Date: Sat, 31 May 2025 08:59:30 +0000
Message-ID: <412068.rc2117582260@nixpkgs.nixlore.dev>
In-Reply-To: <412068.rc2116513675@nixpkgs.nixlore.dev>
References: <412068@nixpkgs.nixlore.dev> <412068.rc2116513675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412068#discussion_r2117582260
X-GitHub-Login: wolfgangwalther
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

I now added a limit of 10k characters for a single diff in the markdown file. The full diff is still available in the runner logs. I added a separate commit, because everything else is unchanged (except for a small bugfix when running the script locally without markdown). More details in the commit message:

> GitHub comments have a length limit, so we can't just dump everything. The 10k limit is arbitrary, but the assumption is that reviewing the range-diff is not the sensible thing to do once it becomes a certain size - reviewing the regular diff and treating the commit as "new" is easier to do in that case. Thus, truncating should work out fine, especially when the full range-diff is still available in the runner log.
>
> This could still end up in with an error, if a PR has multiple commits, which all hit the limit. Let's get there first, before we try to fix that hypothetical case, too.

We can adjust the 10k value later, if we need to.
