From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] workflows/check-cherry-picks: post review comments
Date: Fri, 30 May 2025 19:30:04 +0000
Message-ID: <412068.rc2116516341@nixpkgs.nixlore.dev>
In-Reply-To: <412068.rc2116513675@nixpkgs.nixlore.dev>
References: <412068@nixpkgs.nixlore.dev> <412068.rc2116513675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412068#discussion_r2116516341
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

What will happen if we hit that limit? Will the api request fail?
