From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Alternate more flexible code owners mechanism, soon to avoid mass pings
Date: Fri, 04 Oct 2024 22:44:00 +0000
Message-ID: <336261.rc1788394298@nixpkgs.nixlore.dev>
In-Reply-To: <336261.rc1788214088@nixpkgs.nixlore.dev>
References: <336261@nixpkgs.nixlore.dev> <336261.rc1788214088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336261#discussion_r1788394298
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/request-reviews/request-reviews.sh b/ci/request-reviews/request-reviews.sh
> @@ -0,0 +1,76 @@
> [...]
> +
> +log "Checking correctness of the base branch"
> +"$SCRIPT_DIR"/verify-base-branch.sh "$tmp/nixpkgs.git" "$headRef" "$baseRepo" "$baseBranch" "$prRepo" "$prBranch"
> +
> +log "Getting code owners to request reviews from"
> +"$SCRIPT_DIR"/get-reviewers.sh "$tmp/nixpkgs.git" "$baseBranch" "$headRef" "$ownersFile" "$prAuthor" > "$tmp/reviewers.json"
> +
> +log "Requesting reviews from: $(<"$tmp/reviewers.json")"

The [API call](https://docs.github.com/en/rest/pulls/review-requests?apiVersion=2022-11-28#request-reviewers-for-a-pull-request) doesn't mention anything, and neither does https://github.com/dead-claudia/github-limits. The web interface says "Request up to 15 reviewers", but obviously we have many more for the mass pings. I guess we'll just see it when it happens, e.g. once https://github.com/NixOS/nixpkgs/pull/322537 is undrafted
