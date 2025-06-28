From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Marvin v3: Tracking a PR's lifecycle
Date: Sat, 28 Jun 2025 14:45:22 +0000
Message-ID: <371069.c3015366771@nixpkgs.nixlore.dev>
In-Reply-To: <371069@nixpkgs.nixlore.dev>
References: <371069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/371069#issuecomment-3015366771
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

re: `needs review` / `needs changes`. Maybe we could base this off of the last activity that happened on a PR. Last activity was a (force-)push? Somebody needs to look at it. Last activity was some kind of comment? The author *probably* needs to do something...

Hmm.. not really sure about the second part.

Alternative: Have those labels, but don't set them automatically. The author decides when they need review and set the label. The reviewers decide when enough review was given and set the "needs changes" label.

Probably not going to work well.

---

I'm thinking in a different direction: Imho, we have a problem of "reviewers requested, but they won't ever come back to you with a word". How about.. we develop something that *expires review requests*? For example, if a reviewer doesn't respond after two weeks - their review request is removed. Once the PR has no reviewers anymore - it goes back to `needs: reviewer`.

When an author addresses all review comments, they can request review from that reviewer again, restarting the countdown.

The overall lifecycle of a PR would happen in 4 stages:
1. Finding reviewers. Via rebuilds/maintainers. Via codeowners. Manually. Reverse via `needs: reviewer` label.
  Too many maintainers/codeowners? Instead of skipping the request, try to make a good selection and ping them. Once they expire - ping others.
2. We have reviewers and reviews are happening. We don't need separate labels for reviews/changes, the interactions + notifications should drive the PR forward. At some point the PR will either stall and go back to 1 - or be approved and go to 3. (Optional, if we want to track this state, we can add a `needs: approval` to reflect that all participants should now work towards making the PR approvable and doing so)
3. Finding committers, once we have approvals (maybe we require 2 or so). First and foremost committers directly involved. Also reverse via `needs: committer` label. Maybe we can even ping committers randomly - or based on some rules: Recent activity, recently change similar files, dunno. Or round-robin. Or maybe manage a list/team of committers who are OK to be pinged that way.
4. Once we have identified a committer, we add them as the **Assignee** of the PR. If you're getting assigned to a PR, you are expected to make a call about committing it. If you think this is not ready to merge, there should be a way to "reset" the approvals somehow, to allow the PR go back to 2. Ofc, you can also unassign yourself if you don't intend to do anything about the PR. We should then also "expire" the committer if they don't interact within time X, thus going back to 3.

(OK this went a bit further than I thought when I started writing the comment)
