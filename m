From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ci/request-reviews: request reviewers 1-by-1
Date: Sat, 04 Jan 2025 17:16:18 +0000
Message-ID: <370857.rc1903127928@nixpkgs.nixlore.dev>
In-Reply-To: <370857.rc1903105063@nixpkgs.nixlore.dev>
References: <370857@nixpkgs.nixlore.dev> <370857.rc1903105063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370857#discussion_r1903127928
X-GitHub-Login: infinisil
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

The fixups look good to me!

> Should we enable DRY_MODE for maintainer requests, too?

Yeah definitely. Will involve mirroring https://github.com/NixOS/nixpkgs/blob/a1945f760a8fe019a4d753808de424dcd4e5b3cf/.github/workflows/codeowners-v2.yml#L27 and https://github.com/NixOS/nixpkgs/blob/a1945f760a8fe019a4d753808de424dcd4e5b3cf/.github/workflows/codeowners-v2.yml#L34-L35 Could be done in a separate PR though
