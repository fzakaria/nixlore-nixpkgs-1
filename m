From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Avoid rerequesting reviews with the new codeowners mechanism
Date: Wed, 09 Oct 2024 20:48:38 +0000
Message-ID: <347592.rc1794206303@nixpkgs.nixlore.dev>
In-Reply-To: <347592.patch.9a054bb9ddf6@nixpkgs.nixlore.dev>
References: <347592@nixpkgs.nixlore.dev> <347592.patch.9a054bb9ddf6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347592#discussion_r1794206303
X-GitHub-Login: philiptaron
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

Comment warning: complete nitpicking.

As a matter of order, what makes the most sense to me is:

1. headRef
2. ownersFile
3. baseRepo
4. baseBranch
5. prNumber
6. prAuthor

plus then aligning these names with the names of the variables in the get-reviewers script.
