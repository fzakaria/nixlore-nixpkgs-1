From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Alternate more flexible code owners mechanism, soon to avoid mass pings
Date: Fri, 04 Oct 2024 23:00:01 +0000
Message-ID: <336261.rc1788400745@nixpkgs.nixlore.dev>
In-Reply-To: <336261.rc1788209303@nixpkgs.nixlore.dev>
References: <336261@nixpkgs.nixlore.dev> <336261.rc1788209303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336261#discussion_r1788400745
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

There's actually some helpful reusable actions to help with this, and I've used this before [here](https://github.com/NixOS/nixfmt/blob/d0c0cda4fe6b7ae2b9aa37f3ee15e6412573eb01/.github/workflows/main.yml#L39-L94) ([in action](https://github.com/NixOS/nixfmt/pull/254#issuecomment-2356858761)).

But yeah agreed, I think it's fine to just not worry about the double comment for now. We can revisit if it becomes a problem.
