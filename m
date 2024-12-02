From: "keysmashes" <keysmashes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci: add mergify rules for nixpkgs
Date: Mon, 02 Dec 2024 17:57:42 +0000
Message-ID: <360340.rc1866337065@nixpkgs.nixlore.dev>
In-Reply-To: <360340.rc1864861582@nixpkgs.nixlore.dev>
References: <360340@nixpkgs.nixlore.dev> <360340.rc1864861582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360340#discussion_r1866337065
X-GitHub-Login: keysmashes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.mergify.yml b/.mergify.yml
> @@ -0,0 +1,23 @@
> [...]
> +      - check-success=Request
> +      - check-success=Tag
> +      - check-success=editorconfig-check
> +      - check-success=label-pr
> +      - check-success=nix-files-parseable-check
> +      - check-success=nixfmt-check
> +      - check-success=nixpkgs-vet
> +    merge_method: rebase

I strongly feel we should avoid rebase merges, not codify them as policy. They make it difficult to tell (without referring to GitHub) whether a commit is actually "finished" or "halfway through a PR". Yes, commits should be atomic so it shouldn't matter, but in reality they're not: if, say, a large staging-next PR contains a commit that breaks something, which is then fixed by a followup commit before the merge is done, it's not necessarily the casse that the PR will be modified to combine the breaking and fixing commits; therefore, it is useful to preserve in history "this entire set of changes we merged in was good, but halfway through the PR things might be broken".

Rebase merges also (aiui) make it impossible to use `git branch -d` to delete a branch iff it's been merged, since you lose any machine-readable relationship between "the commits you made" and "the commits that are on `master`".

See also nixpkgs-merge-bot which, afaict, just does "whatever the default is": https://github.com/NixOS/nixpkgs-merge-bot/blob/54faae5c11ae4fc092aabc37c76219fd233da973/nixpkgs_merge_bot/github/GitHubClient.py#L210-L212
