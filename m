From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] workflows/check-cherry-picks: post review comments
Date: Sat, 31 May 2025 22:04:50 +0000
Message-ID: <412068.rc2118301410@nixpkgs.nixlore.dev>
In-Reply-To: <412068.rc2118299157@nixpkgs.nixlore.dev>
References: <412068@nixpkgs.nixlore.dev> <412068.rc2118299157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412068#discussion_r2118301410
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

Dismissed reviews no longer count as "requesting changes", so I think that rules out some of the weird states I was imagining.
