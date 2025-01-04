From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ci/request-reviews: request reviewers 1-by-1
Date: Sat, 04 Jan 2025 14:34:52 +0000
Message-ID: <370857.rc1903108542@nixpkgs.nixlore.dev>
In-Reply-To: <370857.rc1903105063@nixpkgs.nixlore.dev>
References: <370857@nixpkgs.nixlore.dev> <370857.rc1903105063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370857#discussion_r1903108542
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/request-reviews/request-code-owner-reviews.sh b/ci/request-reviews/request-code-owner-reviews.sh
> @@ -77,20 +77,6 @@ if ! "$SCRIPT_DIR"/verify-base-branch.sh "$tmp/nixpkgs.git" "$headRef" "$baseRep
> [...]
> 
> -log "Getting code owners to request reviews from"
> -"$SCRIPT_DIR"/get-reviewers.sh "$tmp/nixpkgs.git" "$ownersFile" "$baseBranch" "$headRef" | \
> -    "$SCRIPT_DIR"/process-reviewers.sh "$baseRepo" "$prNumber" "$prAuthor" > "$tmp/reviewers.json"
> -
> -log "Requesting reviews from: $(<"$tmp/reviewers.json")"
> -
> -if ! response=$(effect gh api \

Added two fixups to put back the effect part, let me know when they are OK to squash.

This brings up the question: Should we enable DRY_MODE for maintainer requests, too?
