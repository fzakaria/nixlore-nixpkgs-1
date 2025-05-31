From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] workflows/check-cherry-picks: post review comments
Date: Sat, 31 May 2025 21:51:15 +0000
Message-ID: <412068.rc2118296221@nixpkgs.nixlore.dev>
In-Reply-To: <412068.patch.856792f93ef4@nixpkgs.nixlore.dev>
References: <412068@nixpkgs.nixlore.dev> <412068.patch.856792f93ef4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412068#discussion_r2118296221
X-GitHub-Login: MattSturgeon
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

+1 for highlighting that the limit is arbitrary. I guess in theory, a PR with a number of large individual commits could still hit GitHub's limit, despite _each_ diff being limited to 10k. Should this also get a brief mention?
