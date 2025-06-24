From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] workflows/labels: manage stale & merge conflict labels
Date: Tue, 24 Jun 2025 14:56:35 +0000
Message-ID: <419481.rc2164256523@nixpkgs.nixlore.dev>
In-Reply-To: <419481.rc2164200690@nixpkgs.nixlore.dev>
References: <419481@nixpkgs.nixlore.dev> <419481.rc2164200690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419481#discussion_r2164256523
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/labels.yml b/.github/workflows/labels.yml
> @@ -215,11 +215,28 @@ jobs:
> [...]
> +                      ...context.repo,
> +                      issue_number,
> +                      per_page: 100
> +                    }
> +                  ))
> +                  // We also ignore base_ref_force_pushed, which will not happen in nixpkgs, but
> +                  // is very useful for testing in forks.
> +                  .findLast(({ event }) => !['labeled', 'unlabeled', 'base_ref_force_pushed'].includes(event))

I went through the list, and I think we should indeed list those explicitly that will cause a PR / issue to be "not stale".

Here's which events I think we should count:
- assigned
- commented
- committed
- head_ref_force_pushed
- milestoned
- pinned
- ready_for_review
- renamed :question: 
- reopened
- review_dismissed
- review_requested
- reviewed
- unlocked :question:
- unmarked_as_duplicate

I'm not 100% sure about renamed and unlocked. I'm leaning towards excluding renamed, because it's very much thinkable to edit issues in bulk, fixing up titles to a certain pattern - without actually engaging with them more. And I'm leaning towards including unlocked.

Here are some events that I would explicitly *exclude* from the list. They are some kind of activity, but of the type that indicates that no further engagement is planned with this event:
- convert_to_draft
- demilestoned
- review_request_removed
- unassigned
- unpinned

(notable: The event I am explicitly excluding in the code right now, and which I had seen in my fork, `base_ref_force_pushed` - seems to be undocumented !?)
