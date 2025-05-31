From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] workflows/check-cherry-picks: post review comments
Date: Sat, 31 May 2025 21:58:55 +0000
Message-ID: <412068.rc2118299157@nixpkgs.nixlore.dev>
In-Reply-To: <412068.patch.856792f93ef4@nixpkgs.nixlore.dev>
References: <412068@nixpkgs.nixlore.dev> <412068.patch.856792f93ef4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412068#discussion_r2118299157
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/check-cherry-picks.yml b/.github/workflows/check-cherry-picks.yml
> @@ -24,8 +25,105 @@ jobs:
> [...]
> +                // If a review is still pending, we can just update this instead
> +                // of posting a new one.
> +                review.state == 'CHANGES_REQUESTED' ||
> +                // No need to post a new review, if an older one with the exact
> +                // same content had already been dismissed.
> +                review.body == body
> +              )
> +            )

As `find` returns the first match, could it happen that an old review is dismissed, and new changes come along that update the review, but it incorrectly stays dismissed?

Also, is it possible to get into a state where there are multiple review comments (e.g. one is dismissed, then another different one is posted)? In that scenario I think this `find` might find the wrong one.

Just trying to wrap my head around whether there are any weird states we could get into, where our assumptions are broken regarding which review comments should be updated.

Maybe I'm just looking at it too hard; it looked fine the last three times I read it 😅
