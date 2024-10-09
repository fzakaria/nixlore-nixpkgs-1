From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Avoid rerequesting reviews with the new codeowners mechanism
Date: Wed, 09 Oct 2024 21:50:05 +0000
Message-ID: <347592.rc1794284206@nixpkgs.nixlore.dev>
In-Reply-To: <347592.rc1794206303@nixpkgs.nixlore.dev>
References: <347592@nixpkgs.nixlore.dev> <347592.rc1794206303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347592#discussion_r1794284206
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/request-reviews/request-reviews.sh b/ci/request-reviews/request-reviews.sh
> @@ -80,7 +80,7 @@ if ! "$SCRIPT_DIR"/verify-base-branch.sh "$tmp/nixpkgs.git" "$headRef" "$baseRep
>  fi
>  
>  log "Getting code owners to request reviews from"
> -"$SCRIPT_DIR"/get-reviewers.sh "$tmp/nixpkgs.git" "$baseBranch" "$headRef" "$ownersFile" "$prAuthor" > "$tmp/reviewers.json"
> +"$SCRIPT_DIR"/get-reviewers.sh "$tmp/nixpkgs.git" "$baseBranch" "$headRef" "$ownersFile" "$prAuthor" "$baseRepo" "$prNumber" > "$tmp/reviewers.json"

Done, but I moved `headRef` before `prNumber` because both are related to the PR :)
