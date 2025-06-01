From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] workflows/check-cherry-picks: post review comments
Date: Sun, 01 Jun 2025 07:35:11 +0000
Message-ID: <412068.rc2118836114@nixpkgs.nixlore.dev>
In-Reply-To: <412068.rc2118296221@nixpkgs.nixlore.dev>
References: <412068@nixpkgs.nixlore.dev> <412068.rc2118296221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412068#discussion_r2118836114
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/check-cherry-picks.sh b/ci/check-cherry-picks.sh
> @@ -75,23 +101,37 @@ while read -r new_commit_sha ; do
> [...]
> \n>" >> $markdown_file
> +          echo '> ```diff' >> $markdown_file
> +          # The output of `git range-diff` is indented with 4 spaces, which we need to match with the
> +          # code blocks indent to get proper syntax highlighting on GitHub.
> +          # Also limit the output to 10k bytes (and remove the last, potentially incomplete line), because
> +          # GitHub comments are limited in length. The value of 10k is arbitrary with the assumption, that
> +          # after the range-diff becomes a certain size, a reviewer is better off reviewing the regular diff
> +          # in GitHub's UI anyway, thus treating the commit as "new" and not cherry-picked.

I added comments in both the script where the truncation happens, as well as the workflow where the comment is posted. Thus if anybody every hits this, they are likely to read the comment next to where the request was made, with the suggestion to split up those commits.
