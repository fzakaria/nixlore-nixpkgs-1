From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] workflows/check-cherry-picks: post review comments
Date: Fri, 30 May 2025 06:19:35 +0000
Message-ID: <412068.c2921345986@nixpkgs.nixlore.dev>
In-Reply-To: <412068@nixpkgs.nixlore.dev>
References: <412068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412068#issuecomment-2921345986
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> All's well until you have to (force) push multiple times, and you'll be spammed with a message and request changes.

So, the current behavior, as explained at length in the commit message, is:
- When the review has not been attended to (aka is not dismissed, yet), the **existing comment will be updated**. No notification, no new comment, nothing.
- When the review comment had been dismissed already, and the push doesn't change the content of the comment, **no new comment will be posted**. No notification, nothing. After all, the exact same change had been "accepted" already. This can happen for example when you realize that you need to add a few commits to make it actually work and those new commits are exact cherry-picks without warnings. You won't get anything for that.

The only case where you get multiple comments is, when you push state A, reviewer accepts state A by dismissal, you push state B with different warnings... then you get a **new** comment with state B. And that's good, because we **need** new reviewer attention in that case.

So, I think this should strike a very good balance between doing the right thing and not being too annoying to deal with.
