From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Alternate more flexible code owners mechanism, soon to avoid mass pings
Date: Fri, 04 Oct 2024 22:37:34 +0000
Message-ID: <336261.rc1788391603@nixpkgs.nixlore.dev>
In-Reply-To: <336261.rc1788209303@nixpkgs.nixlore.dev>
References: <336261@nixpkgs.nixlore.dev> <336261.rc1788209303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336261#discussion_r1788391603
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/request-reviews/verify-base-branch.sh b/ci/request-reviews/verify-base-branch.sh
> @@ -0,0 +1,96 @@
> [...]
> +        log "Make sure you know the right base branch for your changes: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#branch-conventions, then:"
> +        log "- If the changes should go to the $testBranch branch instead, change the base branch accordingly:"
> +        log "  https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/proposing-changes-to-your-work-with-pull-requests/changing-the-base-branch-of-a-pull-request"
> +        log "- If the changes should go to the $baseBranch branch, rebase your PR onto merge base with the $testBranch branch:"
> +        log "  git rebase --onto $prMergeBase $testMergeBase && git push --force-with-lease"
> +        log -en "\e[0m"
> +        exit 1
> +    fi

I did think of it briefly. It does introduce more side effects: Comments could end up being posted multiple times for subsequent pushes, as each triggers a CI run. While requesting reviews is also a side-effect, it's an idempotent one, so it doesn't matter if it's done many times.

However thinking about this more deeply, I think the benefit of guiding newcomers in how to handle such scary situation smoothly outweighs the downside of an occasional double comment (if it even ever occurs), so let's do this :)
