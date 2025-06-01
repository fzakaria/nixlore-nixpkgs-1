From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] workflows/check-cherry-picks: post review comments
Date: Sun, 01 Jun 2025 06:54:43 +0000
Message-ID: <412068.rc2118811688@nixpkgs.nixlore.dev>
In-Reply-To: <412068.rc2118299157@nixpkgs.nixlore.dev>
References: <412068@nixpkgs.nixlore.dev> <412068.rc2118299157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412068#discussion_r2118811688
X-GitHub-Login: wolfgangwalther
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

> As `find` returns the first match, could it happen that an old review is dismissed, and new changes come along that update the review, but it incorrectly stays dismissed?

You answered that part yourself with your next comment.

> Also, is it possible to get into a state where there are multiple review comments (e.g. one is dismissed, then another different one is posted)? In that scenario I think this `find` might find the wrong one.

Yes, this scenario is very well possible and legit. But find is still correct in this case, because there can only be one non-dismissed review. That's because we're always updating it in that case. There could be a theoretical edge-case when a manual dismissal happens right between making that first request and the update/create... but I think that's so unlikely to be irrelevant. Also, we couldn't fix it by replacing `find` anyway.

So I think `find` should work well here.
