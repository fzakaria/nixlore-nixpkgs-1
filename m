From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Alternate more flexible code owners mechanism, soon to avoid mass pings
Date: Fri, 04 Oct 2024 22:41:11 +0000
Message-ID: <336261.rc1788393175@nixpkgs.nixlore.dev>
In-Reply-To: <336261.rc1788209303@nixpkgs.nixlore.dev>
References: <336261@nixpkgs.nixlore.dev> <336261.rc1788209303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336261#discussion_r1788393175
X-GitHub-Login: winterqt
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

> Comments could end up being posted multiple times for subsequent pushes

We could do a GH API query for the comments and quickly grep for our (the app's) user ID, but now I'm trying to think if there'd be a situation where the message could be different per screw up down the line (e.g. user thinks they set to the right base branch, but then they screw up the rebase). Right now, this leads to the same comment, but what if we do some magic to get more intelligent remediation commands at some point? All's this to say that the double commenting may be a good thing, if my explanation makes sense.
