From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] workflows/check-cherry-picks: post review comments
Date: Fri, 30 May 2025 19:34:24 +0000
Message-ID: <412068.rc2116521853@nixpkgs.nixlore.dev>
In-Reply-To: <412068.rc2116513675@nixpkgs.nixlore.dev>
References: <412068@nixpkgs.nixlore.dev> <412068.rc2116513675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412068#discussion_r2116521853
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

If we ever want to add this as a "required check to pass", we will need to handle it. But I would like to get some experience / data first - aka how likely is it that, we're going to hit this limit?

I imagine we'd need to have quite a big diff to do so, but my intuition might be wrong. And once we have a really big diff on a cherry-pick, it's questionable whether the commit should really.. be a separate, non-cherry-picked commit. In which case the warning would be much shorter, because it becomes a single sentence.

So I'd say, we let it fail for now and see where that goes?
