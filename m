From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] `pkgs/by-name`: Enable gradual migration checks and add `run-local.sh`
Date: Wed, 20 Dec 2023 16:39:00 +0000
Message-ID: <274591.rc1432944692@nixpkgs.nixlore.dev>
In-Reply-To: <274591.rc1432937320@nixpkgs.nixlore.dev>
References: <274591@nixpkgs.nixlore.dev> <274591.rc1432937320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274591#discussion_r1432944692
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/nixpkgs-check-by-name/scripts/run-local.sh b/pkgs/test/nixpkgs-check-by-name/scripts/run-local.sh
> @@ -0,0 +1,66 @@
> [...]
> +
> +echo >&2 -n "Creating Git worktree for the base branch in $tmp/base.. "
> +git worktree add -q "$tmp/base" "$baseSha"
> +cleanup_commands+=('git worktree remove --force "$tmp/base"')
> +echo >&2 "Done"
> +
> +echo >&2 -n "Merging base branch into the HEAD commit in $tmp/merged.. "
> +git -C "$tmp/merged" merge -q --no-edit "$baseSha" 2>/dev/null

Oh yeah I disabled it originally because the messages can get really long if files need to be merged, but this isn't a problem in practice. I removed the pipe to `/dev/null` now.
