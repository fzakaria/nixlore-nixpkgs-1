From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] workflows/labels: manage stale & merge conflict labels
Date: Tue, 24 Jun 2025 15:12:39 +0000
Message-ID: <419481.rc2164292195@nixpkgs.nixlore.dev>
In-Reply-To: <419481.rc2164200690@nixpkgs.nixlore.dev>
References: <419481@nixpkgs.nixlore.dev> <419481.rc2164200690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419481#discussion_r2164292195
X-GitHub-Login: MattSturgeon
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

> I'm leaning towards excluding renamed, because it's very much thinkable to edit issues in bulk, fixing up titles to a certain pattern

Would it be reasonable to use "renamed by author", or is that not worth the complexity?

I'm skeptical of avoiding events just because they could be from "bulk actions". Inevitably at some point someone will want to bulk update _something_ that we decided should affect stale-ness.

> Here are some events that I would explicitly _exclude_ from the list. They are some kind of activity, but of the type that indicates that no further engagement is planned with this event:

Makes sense that events that seem to indicate a _reduction_ in engagement shouldn't reset "stale" status. :+1:

> notable: The event I am explicitly excluding in the code right now, and which I had seen in my fork, `base_ref_force_pushed` - seems to be undocumented !?

Nice!
