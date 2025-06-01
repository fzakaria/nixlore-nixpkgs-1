From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] workflows/check-cherry-picks: post review comments
Date: Sun, 01 Jun 2025 06:57:04 +0000
Message-ID: <412068.rc2118812308@nixpkgs.nixlore.dev>
In-Reply-To: <412068.rc2118294477@nixpkgs.nixlore.dev>
References: <412068@nixpkgs.nixlore.dev> <412068.rc2118294477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412068#discussion_r2118812308
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/check-cherry-picks.sh b/ci/check-cherry-picks.sh
> @@ -75,23 +101,37 @@ while read -r new_commit_sha ; do
> [...]
> +          # Also limit the output to 10k bytes (and remove the last, potentially incomplete line), because
> +          # GitHub comments are limited in length. The value of 10k is arbitrary with the assumption, that
> +          # after the range-diff becomes a certain size, a reviewer is better off reviewing the regular diff
> +          # in GitHub's UI anyway, thus treating the commit as "new" and not cherry-picked.
> +          max_length=10000
> +          truncated="$($range_diff_common | tail -n +2 | sed -Ee 's/^ {4}/> /g' \
> +            | head -c $max_length)"
> +          if [ "${#truncated}" -ge $max_length ]; then

You're right, it would be cleaner to store the full diff, then do the check, then do the truncation.
